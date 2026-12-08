import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

import 'finance_endpoints.dart';

abstract class FinanceRemoteDataSource {
  Future<void> connect();

  Stream<Map<String, dynamic>> get currencyUpdates;

  Future<void> disconnect();
}

class FinanceRemoteDataSourceImpl implements FinanceRemoteDataSource {
  WebSocketChannel? _channel;

  @override
  Future<void> connect() async {
    if (_channel != null) return;

    final uri = FinanceEndpoints.trackCurrencies;

    if (uri.queryParameters['token']?.isEmpty ?? true) {
      throw Exception('Finnhub API key is missing');
    }

    final channel = WebSocketChannel.connect(uri);
    _channel = channel;

    try {
      await channel.ready;

      for (final symbol in FinanceEndpoints.currencies) {
        channel.sink.add(jsonEncode({'type': 'subscribe', 'symbol': symbol}));
      }
    } catch (_) {
      await disconnect();
      rethrow;
    }
  }

  @override
  Stream<Map<String, dynamic>> get currencyUpdates {
    final channel = _channel;

    if (channel == null) {
      throw StateError('WebSocket is not connected');
    }

    return channel.stream.map((message) {
      final decoded = jsonDecode(message.toString());

      if (decoded is! Map) {
        throw const FormatException('Invalid Finnhub response format');
      }

      return Map<String, dynamic>.from(decoded);
    });
  }

  @override
  Future<void> disconnect() async {
    final channel = _channel;
    _channel = null;

    if (channel != null) {
      await channel.sink.close();
    }
  }
}
