import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:equatable/equatable.dart';

enum FinanceStatus { initial, loading, loaded, error }

enum ConnectionStatus { disconnected, connecting, live, reconnecting }

class FinanceState extends Equatable {
  final FinanceStatus status;
  final ConnectionStatus connectionStatus;

  final List<Forex> currencies;

  final String? errorMessage;

  const FinanceState({
    this.status = FinanceStatus.initial,
    this.connectionStatus = ConnectionStatus.disconnected,
    this.currencies = const [],
    this.errorMessage,
  });

  FinanceState copyWith({
    FinanceStatus? status,
    ConnectionStatus? connectionStatus,
    List<Forex>? currencies,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FinanceState(
      status: status ?? this.status,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      currencies: currencies ?? this.currencies,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    connectionStatus,
    currencies,
    errorMessage,
  ];
}
