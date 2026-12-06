
import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:equatable/equatable.dart';

enum MatchesStatus { initial, loading, loaded, error }

enum ConnectionStatus {
  connecting,
  live,
  reconnecting,
  disconnected,
}

class MatchesState extends Equatable {
  const MatchesState({
    this.status = MatchesStatus.initial,
    this.connectionStatus = ConnectionStatus.disconnected,
    this.matches = const [],
    this.errorMessage,
    this.streamErrorMessage,
  });

  final MatchesStatus status;
  final ConnectionStatus connectionStatus;

  final List<MatchModel> matches;

  final String? errorMessage;
  final String? streamErrorMessage;

  MatchesState copyWith({
    MatchesStatus? status,
    ConnectionStatus? connectionStatus,
    List<MatchModel>? matches,
    String? errorMessage,
    bool clearError = false,
    String? streamErrorMessage,
    bool clearStreamError = false,
  }) {
    return MatchesState(
      status: status ?? this.status,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      matches: matches ?? this.matches,
      errorMessage: clearError
          ? null
          : (errorMessage ?? this.errorMessage),
      streamErrorMessage: clearStreamError
          ? null
          : (streamErrorMessage ?? this.streamErrorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        connectionStatus,
        matches,
        errorMessage,
        streamErrorMessage,
      ];
}
