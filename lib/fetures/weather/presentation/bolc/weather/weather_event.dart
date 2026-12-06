import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_endpoints.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';

abstract class WeatherEvent {}

class FetchWeatherEvent extends WeatherEvent {}

class FetchAllWeatherEvent extends WeatherEvent {}

class ChangeSavedWeatherEvent extends WeatherEvent {
  final CurrentWeatherEntity weatherEntity;
  ChangeSavedWeatherEvent(this.weatherEntity);
}

class ChangeTabEvent extends WeatherEvent {
  final int index;

  ChangeTabEvent(this.index);
}

class SubscribeToStreamEvent extends WeatherEvent {
  final List<String> cities;
  SubscribeToStreamEvent({this.cities = WeatherEndpoints.allEgypt});
}

class ConnectToLiveMatchesEvent extends WeatherEvent {}

// Stop receiving live matches
class DisconnectFromLiveMatchesEvent extends WeatherEvent {}
