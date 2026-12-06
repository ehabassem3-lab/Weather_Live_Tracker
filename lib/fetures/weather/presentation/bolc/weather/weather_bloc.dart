import 'dart:async';

import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/core/usecase/use_case.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/stream_matches.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_all_weather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_initail_wather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetInitialWeatherUsecase _getInitialWeatherUsecase;
  final GetAllWeatherUsecase _getAllWeatherUsecase;

  WeatherBloc(this._getInitialWeatherUsecase, this._getAllWeatherUsecase)
    : super(WeatherState()) {
    on<ChangeTabEvent>((event, emit) => _onTabChanged(event.index, emit));
    on<FetchAllWeatherEvent>(_onFetchAllWeather);
    on<FetchWeatherEvent>(_onFetchWeather);
    on<ChangeSavedWeatherEvent>(_onChangeSavedWeather);
  }

  Future<void> _onFetchWeather(
    FetchWeatherEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(status: WeatherStatus.loading));

    final result = await _getInitialWeatherUsecase(NoParams());

    await result.fold<Future<void>>(
      (failure) async {
        emit(
          state.copyWith(
            status: WeatherStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (weatherEntity) async {
        String cityName = 'Unknown';

        try {
          cityName =
              await _getCityName(
                latitude: weatherEntity.latitude,
                longitude: weatherEntity.longitude,
              ) ??
              'Unknown';
        } catch (e) {
          cityName = 'Unknown';
        }
        final updatedWeatherEntity = weatherEntity.copyWith(cityName: cityName);

        emit(
          state.copyWith(
            status: WeatherStatus.loaded,
            singleObject: updatedWeatherEntity,
            errorMessage: null,
          ),
        );
      },
    );
  }

  void _onTabChanged(int index, Emitter<WeatherState> emit) {
    emit(state.copyWith(selectedIndex: index));
  }

  void _onChangeSavedWeather(
    ChangeSavedWeatherEvent event,
    Emitter<WeatherState> emit,
  ) {
    if (state.saved.contains(event.weatherEntity)) {
      final updatedSaved = List<CurrentWeatherEntity>.from(state.saved)
        ..remove(event.weatherEntity);
      emit(state.copyWith(saved: updatedSaved));
    } else {
      final updatedSaved = List<CurrentWeatherEntity>.from(state.saved)
        ..add(event.weatherEntity);
      emit(state.copyWith(saved: updatedSaved));
    }
  }

  Future<void> _onFetchAllWeather(
    FetchAllWeatherEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(state.copyWith(listStatus: WeatherStatus.loading));
    final result = await _getAllWeatherUsecase.call(NoParams());

    await result.fold<Future<void>>(
      (failure) async {
        emit(
          state.copyWith(
            listStatus: WeatherStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (listWeatherEntity) async {
        emit(
          state.copyWith(
            listStatus: WeatherStatus.loaded,
            assets: listWeatherEntity,
            errorMessage: null,
          ),
        );
      },
    );
  }
}

Future<String?> _getCityName({
  required double latitude,
  required double longitude,
}) async {
  final placemarks = await placemarkFromCoordinates(latitude, longitude);

  if (placemarks.isEmpty) return null;

  final place = placemarks.first;

  return place.subAdministrativeArea ??
      place.administrativeArea ??
      place.locality ??
      place.subAdministrativeArea ??
      place.administrativeArea;
}
