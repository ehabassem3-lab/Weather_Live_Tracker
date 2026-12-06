import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/matches_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MatchesBloc extends Bloc<WeatherEvent, MatchesState> {
  final GetLiveMatchesUseCase _getLiveMatchesUseCase;

  MatchesBloc(this._getLiveMatchesUseCase) : super(const MatchesState()) {
    on<ConnectToLiveMatchesEvent>(_connectToLiveMatches);
    on<DisconnectFromLiveMatchesEvent>(_disconnectFromLiveMatches);
  }

  Future<void> _connectToLiveMatches(
    ConnectToLiveMatchesEvent event,
    Emitter<MatchesState> emit,
  ) async {
    emit(
      state.copyWith(
        status: MatchesStatus.loading,
        connectionStatus: ConnectionStatus.connecting,
        clearError: true,
      ),
    );

    final Map<String, MatchModel> live = {
      for (final m in state.matches) m.eventKey: m,
    };

    await emit.onEach<Either<Failure, List<MatchModel>>>(
      _getLiveMatchesUseCase(),
      onData: (result) {
        result.fold(
          (failure) => emit(
            state.copyWith(
              status: MatchesStatus.error,
              errorMessage: failure.message,
            ),
          ),
          (updates) {
            if (updates.isEmpty) {
              if (state.status == MatchesStatus.loading) {
                emit(
                  state.copyWith(
                    status: MatchesStatus.loaded,
                    connectionStatus: ConnectionStatus.live,
                    clearError: true,
                  ),
                );
              }
              return; // ignore empty deltas
            }

            for (final m in updates) {
              if (m.isFinished) {
                live.remove(m.eventKey);
              } else {
                live[m.eventKey] = m;
              }
            }

            emit(
              state.copyWith(
                status: MatchesStatus.loaded,
                connectionStatus: ConnectionStatus.live,
                matches: live.values.toList(),
                clearError: true,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _disconnectFromLiveMatches(
    DisconnectFromLiveMatchesEvent event,
    Emitter<MatchesState> emit,
  ) async {
    emit(state.copyWith(connectionStatus: ConnectionStatus.disconnected));
  }
}
