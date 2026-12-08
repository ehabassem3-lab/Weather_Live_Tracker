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


