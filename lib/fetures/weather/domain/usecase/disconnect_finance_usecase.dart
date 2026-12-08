import '../repositories/finance_repository.dart';

class DisconnectCurrenciesUseCase {
  final FinanceRepository repository;

  DisconnectCurrenciesUseCase(this.repository);

  Future<void> call() {
    return repository.disconnect();
  }
}
