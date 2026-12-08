import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';

class ForexModel extends Forex {
  const ForexModel({
    required super.symbol,
    required super.price,
    required super.timestamp,
    required super.volume,
  });

  factory ForexModel.fromJson(Map<String, dynamic> json) {
    return ForexModel(
      symbol: json['s'] as String,
      price: (json['p'] as num).toDouble(),
      timestamp: (json['t'] as num).toInt(),
      volume: (json['v'] as num).toDouble(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {'s': symbol, 'p': price, 't': timestamp, 'v': volume};
  }

  ForexModel copyWith({
    String? symbol,
    double? price,
    int? timestamp,
    double? volume,
  }) {
    return ForexModel(
      symbol: symbol ?? this.symbol,
      price: price ?? this.price,
      timestamp: timestamp ?? this.timestamp,
      volume: volume ?? this.volume,
    );
  }
}
