import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:dartz/dartz.dart';

class GetLiveMatchesUseCase {
  final WeatherRepository repository;

  GetLiveMatchesUseCase(this.repository);

  Stream<Either<Failure, List<MatchModel>>> call() {
    return repository.getLiveMatches();
  }
}
