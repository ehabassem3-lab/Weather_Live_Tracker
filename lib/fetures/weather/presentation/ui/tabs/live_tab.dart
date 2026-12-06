import 'package:coin_live_tracker/core/di/injection_container.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/matches_state.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/matches_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LiveTab extends StatelessWidget {
  const LiveTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MatchesBloc>()..add(ConnectToLiveMatchesEvent()),
      child: const LiveMatchesView(),
    );
  }
}

class LiveMatchesView extends StatelessWidget {
  const LiveMatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Live Matches',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: BlocBuilder<MatchesBloc, MatchesState>(
              builder: (context, state) {
                if (state.status == MatchesStatus.loading &&
                    state.matches.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.status == MatchesStatus.error &&
                    state.matches.isEmpty) {
                  return Center(
                    child: Text(state.errorMessage ?? 'Something went wrong'),
                  );
                }

                if (state.matches.isEmpty) {
                  return const Center(child: Text('No live matches available'));
                }

                return ListView.builder(
                  itemCount: state.matches.length,
                  itemBuilder: (context, index) {
                    final match = state.matches[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(
                          '${match.homeTeam}  ${match.score}  ${match.awayTeam}',
                        ),
                        subtitle: Text(
                          '${match.leagueName} • ${match.countryName}',
                        ),
                        trailing: Text(
                          match.isLive ? 'LIVE' : match.status,
                          style: TextStyle(
                            color: match.isLive ? Colors.red : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
