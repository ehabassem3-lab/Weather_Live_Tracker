import 'package:coin_live_tracker/fetures/weather/data/datasources/FinanceRemoteDataSource%20.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/finance_response.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/repositories/finance_repository.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  final FinanceRemoteDataSource remoteDataSource;

  FinanceRepositoryImpl(this.remoteDataSource);

  @override
  Stream<Either<Failure, Forex>> watchCurrencies() async* {
    try {
      // 1. Connect to Finnhub
      await remoteDataSource.connect();

      // 2. Listen to incoming WebSocket responses
      await for (final response in remoteDataSource.currencyUpdates) {
        // 3. Handle Finnhub error messages
        if (response['type'] == 'error') {
          yield Left(
            ServerFailure(response['msg']?.toString() ?? 'Finnhub error'),
          );
          continue;
        }

        // 4. Ignore ping messages
        if (response['type'] == 'ping') {
          continue;
        }

        // 5. Only process trade messages
        if (response['type'] != 'trade') {
          continue;
        }

        final data = response['data'];

        if (data is! List) {
          yield Left(ServerFailure('Invalid Finnhub trade data'));
          continue;
        }

        // 6. Convert every trade into a Forex entity
        for (final item in data) {
          try {
            if (item is! Map) {
              throw const FormatException('Invalid trade format');
            }

            final json = Map<String, dynamic>.from(item);

            final forex = ForexModel.fromJson(json);

            // 7. Deliver the entity to the presentation layer
            yield Right<Failure, Forex>(forex);
          } catch (e) {
            yield Left(ServerFailure(e.toString()));
          }
        }
      }
    } catch (e) {
      yield Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<void> disconnect() async {
    await remoteDataSource.disconnect();
  }
}
