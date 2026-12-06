import 'package:coin_live_tracker/core/network/dio_client.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/foot_ball_stream.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource_impl.dart';
import 'package:coin_live_tracker/fetures/weather/data/repositories/weather_repository_impl.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_all_weather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_initail_wather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/matches_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> init({String baseUrl = ''}) async {
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(
      () => DioClient(
        baseUrl: baseUrl.isNotEmpty ? baseUrl : 'https://api.open-meteo.com/v1',
      ),
    );
  }
  if (!sl.isRegistered<FootballWebSocket>()) {
    sl.registerLazySingleton<FootballWebSocket>(
      () => FootballWebSocket(
        'ApiKey',
      ),
    );
  }

  if (!sl.isRegistered<WeatherRemoteDataSource>()) {
    sl.registerLazySingleton<WeatherRemoteDataSource>(
      () => WeatherRemoteDatasourceImpl(sl()),
    );
  }
  if (!sl.isRegistered<WeatherRepository>()) {
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(sl(), sl()),
    );
  }
  if (!sl.isRegistered<GetInitialWeatherUsecase>()) {
    sl.registerLazySingleton<GetInitialWeatherUsecase>(
      () => GetInitialWeatherUsecase(sl()),
    );
  }
  if (!sl.isRegistered<GetAllWeatherUsecase>()) {
    sl.registerLazySingleton<GetAllWeatherUsecase>(
      () => GetAllWeatherUsecase(sl()),
    );
  }

  if (!sl.isRegistered<WeatherBloc>()) {
    sl.registerFactory<WeatherBloc>(() => WeatherBloc(sl(), sl()));
  }
  if (!sl.isRegistered<GetLiveMatchesUseCase>()) {
    sl.registerLazySingleton<GetLiveMatchesUseCase>(
      () => GetLiveMatchesUseCase(sl()),
    );
  }

  // BLoC
  if (!sl.isRegistered<MatchesBloc>()) {
    sl.registerFactory<MatchesBloc>(() => MatchesBloc(sl()));
  }
}
