import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/weather_response.dart';

class CurrentWeatherEntity {
  final double latitude;
  final double longitude;
  final String timezone;
  final CurrentWeatherInfoEntity current;
  final CurrentWeatherUnitsEntity units;
  final String? cityName;

  CurrentWeatherEntity({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.current,
    required this.units,
    this.cityName = 'Unknown',
  });
  CurrentWeatherEntity copyWith({
    double? latitude,
    double? longitude,
    String? timezone,
    CurrentWeatherInfoEntity? current,
    CurrentWeatherUnitsEntity? units,
    String? cityName,
  }) {
    return CurrentWeatherEntity(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timezone: timezone ?? this.timezone,
      current: current ?? this.current,
      units: units ?? this.units,
      cityName: cityName ?? this.cityName,
    );
  }

  factory CurrentWeatherEntity.fromModel(CurrentWeatherResponse model) {
    return CurrentWeatherEntity(
      latitude: model.latitude,
      longitude: model.longitude,
      timezone: model.timezone,
      current: CurrentWeatherInfoEntity.fromModel(model.current),
      units: CurrentWeatherUnitsEntity.fromModel(model.currentUnits),
    );
  }

  static List<CurrentWeatherEntity> fromModeList(
    List<CurrentWeatherResponse> models,
    List<Map<String, dynamic>> cities,
  ) {
    return List.generate(models.length, (index) {
      return CurrentWeatherEntity.fromModel(models[index])
          .copyWith(cityName: cities[index]['name'] as String);
    });
  }
}

class CurrentWeatherUnitsEntity {
  final String temperature;
  final String relativeHumidity;
  final String apparentTemperature;
  final String windSpeed;

  CurrentWeatherUnitsEntity({
    required this.temperature,
    required this.relativeHumidity,
    required this.apparentTemperature,
    required this.windSpeed,
  });

  factory CurrentWeatherUnitsEntity.fromModel(CurrentUnits model) {
    return CurrentWeatherUnitsEntity(
      temperature: model.temperature2m,
      relativeHumidity: model.relativeHumidity2m,
      apparentTemperature: model.apparentTemperature,
      windSpeed: model.windSpeed10m,
    );
  }
}

class CurrentWeatherInfoEntity {
  final String time;
  final double temperature;
  final int relativeHumidity;
  final double apparentTemperature;
  final bool isDay;
  final double precipitation;
  final int weatherCode;
  final double windSpeed;

  CurrentWeatherInfoEntity({
    required this.time,
    required this.temperature,
    required this.relativeHumidity,
    required this.apparentTemperature,
    required this.isDay,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed,
  });

  factory CurrentWeatherInfoEntity.fromModel(CurrentWeather model) {
    return CurrentWeatherInfoEntity(
      time: model.time,
      temperature: model.temperature2m,
      relativeHumidity: model.relativeHumidity2m,
      apparentTemperature: model.apparentTemperature,
      isDay: model.isDay,
      precipitation: model.precipitation,
      weatherCode: model.weatherCode,
      windSpeed: model.windSpeed10m,
    );
  }
}
