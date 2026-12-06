import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:equatable/equatable.dart';

enum WeatherStatus { initial, loading, loaded, error }

enum ConnectionStatus { connecting, live, reconnecting, disconnected }

class WeatherState extends Equatable {
  const WeatherState({
    this.selectedIndex = 0,
    this.status = WeatherStatus.initial,
    this.listStatus = WeatherStatus.initial,
    this.connectionStatus = ConnectionStatus.disconnected,
    this.assets = const [],
    this.saved = const [],
    this.streamAssets = const [],
    this.singleObject,
    this.searchQuery = '',
    this.errorMessage,
    this.streamErrorMessage,
  });
  final int selectedIndex;
  final WeatherStatus status;
  final ConnectionStatus connectionStatus;
  final WeatherStatus listStatus;
  final List<CurrentWeatherEntity> saved;
  final List<CurrentWeatherEntity> assets;
  final List<CurrentWeatherEntity> streamAssets;
  final CurrentWeatherEntity? singleObject;
  final String searchQuery;
  final String? errorMessage;
  final String? streamErrorMessage;

  WeatherState copyWith({
    int? selectedIndex,
    WeatherStatus? status,
    WeatherStatus? listStatus,
    ConnectionStatus? connectionStatus,
    List<CurrentWeatherEntity>? saved,
    List<CurrentWeatherEntity>? assets,
    List<CurrentWeatherEntity>? streamAssets,
    CurrentWeatherEntity? singleObject,
    String? searchQuery,
    String? errorMessage,
    bool clearError = false,
    String? streamErrorMessage,
    bool clearStreamError = false,
  }) {
    return WeatherState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      status: status ?? this.status,
      listStatus: listStatus ?? this.listStatus,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      assets: assets ?? this.assets,
      saved: saved ?? this.saved,
      streamAssets: streamAssets ?? this.streamAssets,
      singleObject: singleObject ?? this.singleObject,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      streamErrorMessage: clearStreamError
          ? null
          : (streamErrorMessage ?? this.streamErrorMessage),
    );
  }

  List<CurrentWeatherEntity> get filteredAssets {
    if (searchQuery.isEmpty) {
      return assets;
    } else {
      return assets
          .where(
            (asset) =>
                asset.cityName?.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ??
                false,
          )
          .toList();
    }
  }

  @override
  List<Object?> get props => [
    status,
    connectionStatus,
    saved,
    assets,
    streamAssets,
    singleObject,
    searchQuery,
    errorMessage,
    streamErrorMessage,
    selectedIndex,
    listStatus,
  ];
}
