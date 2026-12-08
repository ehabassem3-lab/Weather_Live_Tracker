import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repositories/finance_repository.dart';

class WatchCurrenciesUseCase {
  final FinanceRepository repository;

  WatchCurrenciesUseCase(this.repository);

  Stream<Either<Failure, Forex>> call() {
    return repository.watchCurrencies();
  }
}
