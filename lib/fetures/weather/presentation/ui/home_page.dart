import 'package:coin_live_tracker/core/utils/responsive.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/tabs/home_content.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileBuilder: (_) => const HomeContent(),
      tabletBuilder: (_) => const HomeContent(),
      desktopBuilder: (_) => const HomeContent(),
    );
  }
}
 