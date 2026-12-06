import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/core/usecase/use_case.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllWeatherUsecase
    implements UseCase<List<CurrentWeatherEntity>, NoParams> {
  final WeatherRepository _repository;

  GetAllWeatherUsecase(this._repository);

  @override
  Future<Either<Failure, List<CurrentWeatherEntity>>> call(
    NoParams params,
  ) async {
    return await _repository.getMultipleWeatheData();
  }
}
