import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';

abstract class FinanceRepository {
  Stream<Either<Failure, Forex>> watchCurrencies();

  Future<void> disconnect();
}
