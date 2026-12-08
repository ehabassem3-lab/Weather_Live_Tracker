import 'dart:async';

import 'package:coin_live_tracker/core/error/exception.dart';
import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_endpoints.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:dartz/dartz.dart';

const topLeagues = {
  'England': 'Premier League',
  'Spain': 'La Liga',
  'Germany': 'Bundesliga',
  'Italy': 'Serie A',
  'France': 'Ligue 1',
  'Netherlands': 'Eredivisie',
};

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, CurrentWeatherEntity>> getInitialWeatherData() async {
    try {
      final weatherResponse = await remoteDataSource.getWeatherData();
      return Right(CurrentWeatherEntity.fromModel(weatherResponse));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(
        ServerFailure(
          e.toString(),
          statusCode: e is ServerException ? e.statusCode : null,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<CurrentWeatherEntity>>>
  getMultipleWeatheData() async {
    try {
      final weatherResponse = await remoteDataSource.getMultipleWeathers();

      return Right(
        CurrentWeatherEntity.fromModeList(
          weatherResponse,
          WeatherEndpoints.egyptCities,
        ),
      );
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }


}
