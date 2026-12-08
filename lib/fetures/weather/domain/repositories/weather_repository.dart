import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:dartz/dartz.dart';

abstract class WeatherRepository {
  Future<Either<Failure, CurrentWeatherEntity>> getInitialWeatherData();
  Future<Either<Failure, List<CurrentWeatherEntity>>> getMultipleWeatheData();
}
