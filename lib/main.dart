import 'package:coin_live_tracker/core/di/injection_container.dart';
import 'package:coin_live_tracker/core/routes/app_router.dart';
import 'package:coin_live_tracker/core/routes/app_routes.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/foot_ball_stream.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/di/injection_container.dart' as di;
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await dotenv.load(fileName: '.env');

  runApp(const StarterApp());
}

/// Root widget for projects built on `flutter_clean_starter`.
class StarterApp extends StatelessWidget {
  const StarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
