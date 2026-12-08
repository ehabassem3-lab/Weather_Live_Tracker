import 'dart:ui' show FontFeature;

import 'package:coin_live_tracker/core/di/injection_container.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/finance.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_bloc.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/finance/finance_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LiveTab extends StatelessWidget {
  const LiveTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<FinanceBloc>(),
      child: const FinanceView(),
    );
  }
}

class FinanceView extends StatelessWidget {
  const FinanceView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<FinanceBloc, FinanceState>(
      builder: (context, state) {
        final isConnecting =
            state.connectionStatus == ConnectionStatus.connecting;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            scrolledUnderElevation: 0,
            centerTitle: false,
            title: Text(
              'Live Markets',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            actions: [
              Padding(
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
              ),
            ],
          ),
          body: Column(
            children: [
              _ConnectionCard(state: state),
              if (state.errorMessage != null)
                _ErrorCard(message: state.errorMessage!),
              Expanded(child: _buildCurrencyList(state)),
            ],
          ),
          bottomNavigationBar: _ConnectionButton(state: state),
        );
      },
    );
  }

  Widget _buildCurrencyList(FinanceState state) {
    if (state.currencies.isEmpty) {
      return state.status == FinanceStatus.loading
          ? const Center(child: CircularProgressIndicator())
          : const _EmptyState();
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      itemCount: state.currencies.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final forex = state.currencies[index];
        return _ForexCard(key: ValueKey(forex.symbol), forex: forex);
      },
    );
  }
}

class _ConnectionCard extends StatelessWidget {
  final FinanceState state;

  const _ConnectionCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final (label, icon) = switch (state.connectionStatus) {
      ConnectionStatus.live => ('Live', Icons.sensors_rounded),
      ConnectionStatus.connecting => ('Connecting', Icons.sync_rounded),
      _ => (
        _capitalize(state.connectionStatus.name),
        Icons.sensors_off_rounded,
      ),
    };

    final count = state.currencies.length;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.secondary],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: colors.onPrimary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Connection',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
                Text(
                  label,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$count ${count == 1 ? 'pair' : 'pairs'}',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static String _capitalize(String value) =>
      value.isEmpty ? value : value[0].toUpperCase() + value.substring(1);
}

/// Stateful so it can remember whether the last price change was up or down.
class _ForexCard extends StatefulWidget {
  final Forex forex;

  const _ForexCard({super.key, required this.forex});

  @override
  State<_ForexCard> createState() => _ForexCardState();
}

class _ForexCardState extends State<_ForexCard>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  static const int _maxPoints = 30;

  // Recent prices for the sparkline, oldest first.
  late final List<double> _history = [widget.forex.price];

  // Keeps the history when the card scrolls off screen.
  @override
  bool get wantKeepAlive => true;

  // 0 = a price just changed (full highlight), 1 = highlight fully faded.
  late final AnimationController _flashController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    value: 1,
  );

  int _direction = 0; // 1 = up, -1 = down, 0 = no change seen yet

  @override
  void didUpdateWidget(_ForexCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final change = widget.forex.price.compareTo(oldWidget.forex.price);
    if (change != 0) {
      _direction = change.sign;
      _history.add(widget.forex.price);
      if (_history.length > _maxPoints) _history.removeAt(0);
      _flashController.forward(from: 0); // restart on every tick
    }
  }

  @override
  void dispose() {
    _flashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required by AutomaticKeepAliveClientMixin
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final forex = widget.forex;

    final pair = forex.symbol.replaceFirst('OANDA:', '').replaceAll('_', '/');
    final base = pair.split('/').first;
    final time = DateTime.fromMillisecondsSinceEpoch(
      forex.timestamp,
    ).toString().substring(11, 19);

    final (trendColor, trendIcon) = switch (_direction) {
      1 => (colors.secondary, Icons.arrow_upward_rounded),
      -1 => (colors.error, Icons.arrow_downward_rounded),
      _ => (colors.onSurfaceVariant, Icons.remove_rounded),
    };

    final first = _history.first;
    final percent = first == 0 ? 0.0 : (forex.price - first) / first * 100;
    final percentText =
        '${percent > 0 ? '+' : ''}${percent.toStringAsFixed(3)}%';

    return AnimatedBuilder(
      animation: _flashController,
      builder: (context, _) {
        // Highlight strength: 1 right after a change, easing down to 0.
        final flash = 1 - Curves.easeOut.transform(_flashController.value);

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color.alphaBlend(
              trendColor.withValues(alpha: 0.16 * flash),
              colors.surface,
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Color.lerp(
                colors.outline.withValues(alpha: 0.6),
                trendColor,
                flash,
              )!,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Color.lerp(
                  colors.primary.withValues(alpha: 0.08),
                  trendColor.withValues(alpha: 0.30),
                  flash,
                )!,
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [colors.primary, colors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        base.length > 3 ? base.substring(0, 3) : base,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pair,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Updated $time',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Transform.scale(
                    scale: 1 + 0.10 * flash,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: trendColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(trendIcon, size: 16, color: trendColor),
                          const SizedBox(width: 4),
                          Text(
                            percentText,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        forex.price.toStringAsFixed(
                          forex.price >= 100 ? 3 : 5,
                        ),
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          color: Color.lerp(
                            colors.onSurface,
                            trendColor,
                            flash,
                          ),
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 110,
                    height: 48,
                    child: CustomPaint(
                      painter: _SparklinePainter(
                        points: List.of(_history),
                        color: trendColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Draws the recent price movement as a line with a soft fill.
class _SparklinePainter extends CustomPainter {
  final List<double> points;
  final Color color;

  const _SparklinePainter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    var low = points.first;
    var high = points.first;
    for (final point in points) {
      if (point < low) low = point;
      if (point > high) high = point;
    }
    final range = high - low;

    final line = Path();
    for (var i = 0; i < points.length; i++) {
      final x = size.width * i / (points.length - 1);
      final y = range == 0
          ? size.height / 2
          : size.height - (points[i] - low) / range * size.height;
      i == 0 ? line.moveTo(x, y) : line.lineTo(x, y);
    }

    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.25),
            color.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_SparklinePainter oldDelegate) =>
      color != oldDelegate.color ||
      points.length != oldDelegate.points.length ||
      Iterable<int>.generate(
        points.length,
      ).any((i) => points[i] != oldDelegate.points[i]);
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.show_chart_rounded,
                size: 48,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No live prices yet',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connect to start receiving updates.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;

  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.error.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: colors.error),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message, style: TextStyle(color: colors.onSurface)),
          ),
        ],
      ),
    );
  }
}

class _ConnectionButton extends StatelessWidget {
  final FinanceState state;

  const _ConnectionButton({required this.state});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isConnected = state.connectionStatus == ConnectionStatus.live;
    final isConnecting = state.connectionStatus == ConnectionStatus.connecting;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          backgroundColor: isConnected
              ? colors.error.withValues(alpha: 0.12)
              : colors.primary,
          foregroundColor: isConnected ? colors.error : colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: isConnecting
            ? null
            : () => context.read<FinanceBloc>().add(
                isConnected
                    ? const DisconnectCurrenciesEvent()
                    : const WatchCurrenciesEvent(),
              ),
        icon: isConnecting
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(
                isConnected ? Icons.stop_rounded : Icons.play_arrow_rounded,
              ),
        label: Text(
          isConnecting
              ? 'Connecting...'
              : isConnected
              ? 'Disconnect'
              : 'Connect to Live Prices',
        ),
      ),
    );
  }
}