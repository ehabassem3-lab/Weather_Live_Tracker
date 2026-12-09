import 'package:coin_live_tracker/core/routes/app_routes.dart';
import 'package:coin_live_tracker/core/widgets/not_found.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/home_page.dart';
import 'package:material_ui/material_ui.dart';


class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomePage());

      default:
        return MaterialPageRoute(builder: (_) => NotFoundPage());
    }
  }
}
