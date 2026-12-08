import 'package:flutter_dotenv/flutter_dotenv.dart';

class FinanceEndpoints {
  static const String _baseUrl = 'wss://ws.finnhub.io';

  static const List<String> currencies = [
    'OANDA:EUR_USD',
    'OANDA:GBP_USD',
    'OANDA:USD_JPY',
    'OANDA:USD_CHF',
    'OANDA:USD_CAD',
    'OANDA:AUD_USD',
    'OANDA:USD_TRY',
    'OANDA:USD_MXN',
    'OANDA:USD_ZAR',
    'OANDA:USD_CNH',
  ];

  static Uri get trackCurrencies {
    final apiKey = dotenv.env['FINNHUB_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('FINNHUB_API_KEY is missing from .env');
    }

    return Uri.parse(_baseUrl).replace(queryParameters: {'token': apiKey});
  }
}
