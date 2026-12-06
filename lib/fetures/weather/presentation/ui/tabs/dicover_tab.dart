import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/weather_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class DiscoverTab extends StatelessWidget {
  const DiscoverTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          return switch (state.listStatus) {
            WeatherStatus.initial => CircularProgressIndicator(),
            WeatherStatus.loading => CircularProgressIndicator(),
            WeatherStatus.loaded => ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.assets.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final weather = state.assets[index];

                return WeatherCard(
                  weather: weather,
                  onSavedClick: () {
                    context.read<WeatherBloc>().add(
                      ChangeSavedWeatherEvent(weather),
                    );
                  },
                );
              },
            ),
            WeatherStatus.error => Center(child: Text("Error")),
          };
        },
      ),
    );
  }
}
