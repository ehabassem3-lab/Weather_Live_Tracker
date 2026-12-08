import 'package:equatable/equatable.dart';

class Forex extends Equatable {
  final String symbol;
  final double price;
  final int timestamp;
  final double volume;

  const Forex({
    required this.symbol,
    required this.price,
    required this.timestamp,
    required this.volume,
  });

  factory Forex.fromJson(Map<String, dynamic> json) {
    return Forex(
      symbol: json['s'] as String,
      price: (json['p'] as num).toDouble(),
      timestamp: (json['t'] as num).toInt(),
      volume: (json['v'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'s': symbol, 'p': price, 't': timestamp, 'v': volume};
  }

  Forex copyWith({
    String? symbol,
    double? price,
    int? timestamp,
    double? volume,
  }) {
    return Forex(
      symbol: symbol ?? this.symbol,
      price: price ?? this.price,
      timestamp: timestamp ?? this.timestamp,
      volume: volume ?? this.volume,
    );
  }

  @override
  List<Object?> get props => [symbol, price, timestamp, volume];
}
