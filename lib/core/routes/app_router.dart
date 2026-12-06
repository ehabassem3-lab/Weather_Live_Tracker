import 'package:coin_live_tracker/core/routes/app_routes.dart';
import 'package:coin_live_tracker/core/widgets/not_found.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../di/injection_container.dart' as di;

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => di.sl<WeatherBloc>()
              ..add(FetchWeatherEvent())
              ..add(FetchAllWeatherEvent()),
            child: const HomePage(),
          ),
        );

      default:
        return MaterialPageRoute(builder: (_) => NotFoundPage());
    }
  }
}
