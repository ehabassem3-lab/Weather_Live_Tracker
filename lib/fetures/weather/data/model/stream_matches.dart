
import 'package:equatable/equatable.dart';

class MatchModel extends Equatable {
  final int id;
  final String homeTeam;
  final String awayTeam;
  final String leagueName;
  final String countryName;
  final String status;
  final String score;
  final bool isLive;

  const MatchModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.leagueName,
    required this.countryName,
    required this.status,
    required this.score,
    required this.isLive,
  });

  String get eventKey => id.toString();

  bool get isFinished {
    final normalized = status.trim().toLowerCase();
    return normalized == 'finished' || normalized == 'ft';
  }

  // JSON -> Dart object
  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: int.tryParse(json['event_key'].toString()) ?? 0,
      homeTeam: json['event_home_team']?.toString() ?? '',
      awayTeam: json['event_away_team']?.toString() ?? '',
      leagueName: json['league_name']?.toString() ?? '',
      countryName: json['country_name']?.toString() ?? '',
      status: json['event_status']?.toString() ?? '',
      score: json['event_final_result']?.toString() ?? '',
      isLive: json['event_live']?.toString() == '1',
    );
  }

  // Dart object -> JSON
  Map<String, dynamic> toJson() {
    return {
      'event_key': id,
      'event_home_team': homeTeam,
      'event_away_team': awayTeam,
      'league_name': leagueName,
      'country_name': countryName,
      'event_status': status,
      'event_final_result': score,
      'event_live': isLive ? '1' : '0',
    };
  }

  // Create a modified copy
  MatchModel copyWith({
    int? id,
    String? homeTeam,
    String? awayTeam,
    String? leagueName,
    String? countryName,
    String? status,
    String? score,
    bool? isLive,
  }) {
    return MatchModel(
      id: id ?? this.id,
      homeTeam: homeTeam ?? this.homeTeam,
      awayTeam: awayTeam ?? this.awayTeam,
      leagueName: leagueName ?? this.leagueName,
      countryName: countryName ?? this.countryName,
      status: status ?? this.status,
      score: score ?? this.score,
      isLive: isLive ?? this.isLive,
    );
  }

  // Compare objects by their values
  @override
  List<Object?> get props => [
        id,
        homeTeam,
        awayTeam,
        leagueName,
        countryName,
        status,
        score,
        isLive,
      ];
}
