import 'dart:async';

import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/connect_fincance_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/disconnect_finance_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'finance_event.dart';
import 'finance_state.dart';

class FinanceBloc extends Bloc<FinanceEvent, FinanceState> {
  final WatchCurrenciesUseCase watchCurrenciesUseCase;
  final DisconnectCurrenciesUseCase disconnectCurrenciesUseCase;

  StreamSubscription? _currencySubscription;

  FinanceBloc(
     this.watchCurrenciesUseCase,
     this.disconnectCurrenciesUseCase,
  ) : super(const FinanceState()) {
    on<WatchCurrenciesEvent>(_onWatchCurrencies);
    on<CurrencyUpdatedEvent>(_onCurrencyUpdated);
    on<CurrencyErrorEvent>(_onCurrencyError);
    on<DisconnectCurrenciesEvent>(_onDisconnectCurrencies);
  }

  Future<void> _onWatchCurrencies(
    WatchCurrenciesEvent event,
    Emitter<FinanceState> emit,
  ) async {
    if (_currencySubscription != null) return;

    emit(
      state.copyWith(
        status: FinanceStatus.loading,
        connectionStatus: ConnectionStatus.connecting,
        clearError: true,
      ),
    );

    _currencySubscription = watchCurrenciesUseCase().listen(
      (result) {
        result.fold(
          (failure) => add(CurrencyErrorEvent(failure.message)),
          (forex) => add(CurrencyUpdatedEvent(forex)),
        );
      },
      onError: (error) {
        add(CurrencyErrorEvent(error.toString()));
      },
      onDone: () {
        add(const DisconnectCurrenciesEvent());
      },
    );
  }

  void _onCurrencyUpdated(
    CurrencyUpdatedEvent event,
    Emitter<FinanceState> emit,
  ) {
    final currencies = List<Forex>.from(state.currencies);

    final index = currencies.indexWhere(
      (item) => item.symbol == event.forex.symbol,
    );

    if (index != -1) {
      currencies[index] = currencies[index].copyWith(
        price: event.forex.price,
        timestamp: event.forex.timestamp,
        volume: event.forex.volume,
      );
    } else {
      currencies.add(event.forex);
    }

    emit(
      state.copyWith(
        status: FinanceStatus.loaded,
        connectionStatus: ConnectionStatus.live,
        currencies: currencies,
        clearError: true,
      ),
    );
  }

  void _onCurrencyError(CurrencyErrorEvent event, Emitter<FinanceState> emit) {
    emit(
      state.copyWith(status: FinanceStatus.error, errorMessage: event.message),
    );
  }

  Future<void> _onDisconnectCurrencies(
    DisconnectCurrenciesEvent event,
    Emitter<FinanceState> emit,
  ) async {
    await _currencySubscription?.cancel();
    _currencySubscription = null;

    await disconnectCurrenciesUseCase();

    emit(state.copyWith(connectionStatus: ConnectionStatus.disconnected));
  }

  @override
  Future<void> close() async {
    await _currencySubscription?.cancel();
    _currencySubscription = null;

    await disconnectCurrenciesUseCase();

    return super.close();
  }
}
