import 'package:coin_live_tracker/core/network/dio_client.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/FinanceRemoteDataSource%20.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource_impl.dart';
import 'package:coin_live_tracker/fetures/weather/data/repositories/finance_repository_impl.dart';
import 'package:coin_live_tracker/fetures/weather/data/repositories/weather_repository_impl.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/finance_repository.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/connect_fincance_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/disconnect_finance_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_all_weather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_initail_wather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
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
  // Remote Data Source
  if (!sl.isRegistered<FinanceRemoteDataSource>()) {
    sl.registerLazySingleton<FinanceRemoteDataSource>(
      () => FinanceRemoteDataSourceImpl(),
    );
  }

  // Repository
  if (!sl.isRegistered<FinanceRepository>()) {
    sl.registerLazySingleton<FinanceRepository>(
      () => FinanceRepositoryImpl(sl()),
    );
  }
  // Watch Currencies
  if (!sl.isRegistered<WatchCurrenciesUseCase>()) {
    sl.registerLazySingleton<WatchCurrenciesUseCase>(
      () => WatchCurrenciesUseCase(sl()),
    );
  }

  // Disconnect Currencies
  if (!sl.isRegistered<DisconnectCurrenciesUseCase>()) {
    sl.registerLazySingleton<DisconnectCurrenciesUseCase>(
      () => DisconnectCurrenciesUseCase(sl()),
    );
  }

  if (!sl.isRegistered<FinanceBloc>()) {
    sl.registerFactory<FinanceBloc>(() => FinanceBloc(sl(), sl()));
  }

  if (!sl.isRegistered<WeatherRemoteDataSource>()) {
    sl.registerLazySingleton<WeatherRemoteDataSource>(
      () => WeatherRemoteDatasourceImpl(sl()),
    );
  }
  if (!sl.isRegistered<WeatherRepository>()) {
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(sl()),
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
}
