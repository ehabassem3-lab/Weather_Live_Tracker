import 'package:coin_live_tracker/core/utils/responsive.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/tabs/dicover_tab.dart';

import 'package:coin_live_tracker/fetures/weather/presentation/ui/tabs/home_tab.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/tabs/live_tab.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/ui/tabs/saved_tab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:material_ui/material_ui.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final List<Widget> tabs = const [
      HomeTab(),
      DiscoverTab(),
      SavedTab(),
      LiveTab(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Weather App")),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          final selectedIndex = state.selectedIndex;

          return Scaffold(
            body: IndexedStack(index: selectedIndex, children: tabs),

            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: colorScheme.surface,
              selectedItemColor: colorScheme.primary,
              unselectedItemColor: colorScheme.onSurfaceVariant,
              currentIndex: selectedIndex,
              onTap: (index) {
                context.read<WeatherBloc>().add(ChangeTabEvent(index));
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.explore_outlined),
                  activeIcon: Icon(Icons.explore),
                  label: 'Discover',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.bookmark_outline),
                  activeIcon: Icon(Icons.bookmark),
                  label: 'Saved',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.live_tv_outlined),
                  activeIcon: Icon(Icons.live_tv),
                  label: "live",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
