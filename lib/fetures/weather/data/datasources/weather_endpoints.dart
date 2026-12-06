import 'dart:convert';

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

  // Egypt METAR stations (named by city so you don't memorize ICAO codes)
  static const String cairo = 'metar.obs.heca'; // Cairo (CAI)
  static const String gizaSphinx =
      'metar.obs.hesx'; // Sphinx / West Cairo (SPX)
  static const String newCapital =
      'metar.obs.hecp'; // New Administrative Capital (CCE)
  static const String alexandria = 'metar.obs.heba'; // Borg El Arab (HBE)
  static const String marsaMatruh = 'metar.obs.hemm'; // Marsa Matruh (MUH)
  static const String elAlamein = 'metar.obs.heal'; // El Alamein (DBB)
  static const String portSaid = 'metar.obs.heps'; // Port Said (PSD)
  static const String sharmElSheikh = 'metar.obs.hesh'; // Sharm El Sheikh (SSH)
  static const String hurghada = 'metar.obs.hegn'; // Hurghada (HRG)
  static const String marsaAlam = 'metar.obs.hema'; // Marsa Alam (RMF)
  static const String luxor = 'metar.obs.helx'; // Luxor (LXR)
  static const String aswan = 'metar.obs.hesn'; // Aswan (ASW)
  static const String assiut = 'metar.obs.heat'; // Assiut (ATZ)
  static const String sohag = 'metar.obs.hemk'; // Sohag (HMB)

  static const List<String> allEgypt = [
    cairo,
    gizaSphinx,
    newCapital,
    alexandria,
    marsaMatruh,
    elAlamein,
    portSaid,
    sharmElSheikh,
    hurghada,
    marsaAlam,
    luxor,
    aswan,
    assiut,
    sohag,
  ];

  static Uri uri(String apiKey) =>
      Uri.parse('wss://wss.allsportsapi.com/live_events')
          .replace(queryParameters: {'APIkey': apiKey, 'timezone': '+03:00'});
}
