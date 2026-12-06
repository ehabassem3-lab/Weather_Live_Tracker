import 'dart:async';
import 'dart:convert';

import 'package:coin_live_tracker/core/error/exception.dart';
import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/foot_ball_stream.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_endpoints.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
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
  final FootballWebSocket webSocket;

  WeatherRepositoryImpl(this.remoteDataSource, this.webSocket);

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

  @override
  Stream<Either<Failure, List<MatchModel>>> getLiveMatches() {
    return webSocket.messages.transform(
      StreamTransformer.fromHandlers(
        handleData: (message, sink) {
          try {
            final decoded = jsonDecode(message.toString());

            if (decoded is! List) {
              sink.add(const Left(ServerFailure('Invalid response format')));
              return;
            }
            print('📊 API returned ${decoded.length} events');

            for (final item in decoded.whereType<Map>()) {
              print(
                'Country: ${item['country_name']} | '
                'League: ${item['league_name']} | '
                'Match: ${item['event_home_team']} vs '
                '${item['event_away_team']}',
              );
            }
            final matches = decoded
                .whereType<Map>()
                .map(
                  (item) =>
                      MatchModel.fromJson(Map<String, dynamic>.from(item)),
                )
                .toList();

            sink.add(Right(matches));
          } catch (e) {
            sink.add(Left(ServerFailure('Failed to parse matches: $e')));
          }
        },
        handleError: (error, stackTrace, sink) {
          sink.add(Left(NetworkFailure(error.toString())));
        },
      ),
    );
  }
}
