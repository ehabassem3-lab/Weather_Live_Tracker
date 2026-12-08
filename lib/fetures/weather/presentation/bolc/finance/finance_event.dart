import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:equatable/equatable.dart';

abstract class FinanceEvent extends Equatable {
  const FinanceEvent();

  @override
  List<Object?> get props => [];
}

class WatchCurrenciesEvent extends FinanceEvent {
  const WatchCurrenciesEvent();
}

class DisconnectCurrenciesEvent extends FinanceEvent {
  const DisconnectCurrenciesEvent();
}

class CurrencyUpdatedEvent extends FinanceEvent {
  final Forex forex;

  const CurrencyUpdatedEvent(this.forex);

  @override
  List<Object?> get props => [forex];
}

class CurrencyErrorEvent extends FinanceEvent {
  final String message;

  const CurrencyErrorEvent(this.message);

  @override
  List<Object?> get props => [message];
}
