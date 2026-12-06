import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/weather_response.dart';

abstract class WeatherRemoteDataSource {
  Future<CurrentWeatherResponse> getWeatherData();
  Future<List<CurrentWeatherResponse>> getMultipleWeathers();
}
