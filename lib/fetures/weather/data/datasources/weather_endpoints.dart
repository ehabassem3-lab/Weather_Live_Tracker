
class WeatherEndpoints {
  static const String sandboxDemo = 'sandbox.demo';
  WeatherEndpoints._();
  static final List<Map<String, dynamic>> egyptCities = [
    {'name': 'Cairo', 'latitude': 30.0444, 'longitude': 31.2358},
    {'name': 'Alexandria', 'latitude': 31.1975, 'longitude': 29.8925},
    {'name': 'Giza', 'latitude': 29.9870, 'longitude': 31.2118},
    {'name': 'Shubra El Kheima', 'latitude': 30.1286, 'longitude': 31.2422},
    {'name': 'Port Said', 'latitude': 31.2625, 'longitude': 32.3061},
    {'name': 'Suez', 'latitude': 29.9667, 'longitude': 32.5333},
    {'name': 'Tanta', 'latitude': 30.7800, 'longitude': 31.0000},
  ];

  static final queryParameters = {
    'latitude': '30.0444',
    'longitude': '31.2357',
    'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m',
    'timezone': 'auto',
  };
  static const String baseUrl = 'https://api.weatherapi.com/v1';

 
}
