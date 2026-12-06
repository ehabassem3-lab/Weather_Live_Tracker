import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/weather_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(15),
          child: Text(
            ' Weather At  :  ${context.select((WeatherBloc bloc) => bloc.state.singleObject?.cityName ?? 'Unknown')}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ),
        SingleChildScrollView(
          child: BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              switch (state.status) {
                case WeatherStatus.initial:
                  return const Center(child: Text('Please wait...'));
                case WeatherStatus.loading:
                  return const Center(child: CircularProgressIndicator());
                case WeatherStatus.loaded:
                  final weatherEntity = state.singleObject;
                  return Center(
                    child: WeatherCard(
                      weather: weatherEntity!,
                      onSavedClick: () {
                        context.read<WeatherBloc>().add(
                          ChangeSavedWeatherEvent(weatherEntity),
                        );
                      },
                    ),
                  );
                case WeatherStatus.error:
                  return Center(
                    child: Text(state.errorMessage ?? 'An error occurred'),
                  );
              }
            },
          ),
        ),
      ],
    );

    // if (state.status == WeatherStatus.loading) {
    //   return const Center(child: CircularProgressIndicator());
    // } else if (state.status == WeatherStatus.error) {
    //   return Center(child: Text(state.errorMessage ?? 'An error occurred'));
    // } else if (state.status == WeatherStatus.loaded) {
    //   final weatherEntity = state.singleObject;
    //   return Center(
    //     child: Column(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         Text('City: ${weatherEntity?.latitude ?? 'Unknown'}'),
    //         Text('City: ${weatherEntity?.longitude ?? 'Unknown'}'),
    //         Text('City: ${weatherEntity?.cityName ?? 'Unknown'}'),
    //         Text(
    //           'Temperature: ${weatherEntity?.current.temperature ?? 'N/A'}°C',
    //         ),
    //         Text(
    //           'Condition: ${weatherEntity?.current.apparentTemperature ?? 'N/A'}',
    //         ),
    //       ],
    //     ),
    //   );
    // } else {
    //   return const Center(child: Text('No data available'));
    // }
  }
}
