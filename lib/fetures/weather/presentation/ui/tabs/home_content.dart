import 'package:coin_live_tracker/core/di/injection_container.dart';
import 'package:coin_live_tracker/core/di/injection_container.dart' as di;
import 'package:coin_live_tracker/core/theme/app_theme.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_state.dart'
    as finance;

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
    final theme = Theme.of(context);

    final List<Widget> tabs = const [
      HomeTab(),
      DiscoverTab(),
      SavedTab(),
      LiveTab(),
    ];

    return MultiBlocProvider(
      providers: [
        BlocProvider<WeatherBloc>(
          create: (context) => di.sl<WeatherBloc>()
            ..add(FetchWeatherEvent())
            ..add(FetchAllWeatherEvent()),
        ),

        BlocProvider<FinanceBloc>(
          create: (context) =>
              di.sl<FinanceBloc>()..add(const WatchCurrenciesEvent()),
        ),
      ],
      child: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, weatherState) {
          final selectedIndex = weatherState.selectedIndex;

          return Scaffold(
            appBar: selectedIndex == 3
                ? AppBar(
                    backgroundColor: theme.scaffoldBackgroundColor,
                    surfaceTintColor: theme.primaryColor,
                    scrolledUnderElevation: 0,
                    centerTitle: false,
                    title: Text(
                      'Live Markets',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    actions: [
                      BlocBuilder<FinanceBloc, finance.FinanceState>(
                        builder: (context, financeState) {
                          final isConnecting =
                              financeState.connectionStatus ==
                              finance.ConnectionStatus.connecting;
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: IconButton.filledTonal(
                              tooltip: 'Refresh',
                              onPressed: isConnecting
                                  ? null
                                  : () => context.read<FinanceBloc>().add(
                                      const WatchCurrenciesEvent(),
                                    ),
                              icon: const Icon(Icons.refresh_rounded),
                            ),
                          );
                        },
                      ),
                    ],
                  )
                : AppBar(
                    backgroundColor: colorScheme.surface,
                    title: Text(
                      'Weather App',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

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
                  label: 'Live',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
