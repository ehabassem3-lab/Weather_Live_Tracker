import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/background_animation.dart';
import 'package:flutter/material.dart';

enum WeatherCondition { sunny, rainy, cloudy }

class WeatherCard extends StatelessWidget {
  final CurrentWeatherEntity weather;
  final Function onSavedClick;
  const WeatherCard({
    super.key,
    required this.weather,
    required this.onSavedClick,
  });
  WeatherCondition _getWeatherCondition(double temperature) {
    if (temperature >= 30) {
      return WeatherCondition.sunny;
    } else if (temperature >= 20) {
      return WeatherCondition.cloudy;
    } else {
      return WeatherCondition.rainy;
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = weather.current;
    final condition = _getWeatherCondition(current.temperature);

    late final String background;
    late final String conditionName;

    switch (condition) {
      case WeatherCondition.sunny:
        background = 'lib/assets/ic_sunny.jpg';
        conditionName = 'Sunny';

      case WeatherCondition.rainy:
        background = 'lib/assets/ic_rainy.jpg';
        conditionName = 'Rainy';

      case WeatherCondition.cloudy:
        background = 'lib/assets/ic_cloudy.jpg';
        conditionName = 'Cloudy';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.directional(start: 10),
          child: Text(
            weather.cityName ?? 'Un Known',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
        ),

        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          height: 192,
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            image: DecorationImage(
              image: AssetImage(background),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              // Dark overlay for readable text
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.60),
                        Colors.black.withValues(alpha: 0.12),
                        Colors.black.withValues(alpha: 0.45),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.bookmark,
                            color: Colors.white,
                            size: 17,
                          ),
                          onPressed: () {
                            onSavedClick();
                          },
                        ),
                        const Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 17,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            weather.cityName ?? 'Unknown location',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        WeatherAnimation(condition: condition, size: 72),
                      ],
                    ),

                    const Spacer(),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '${current.temperature.round()}°',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 58,
                            height: 1,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              conditionName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Feels like ${current.apparentTemperature.round()}°',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
