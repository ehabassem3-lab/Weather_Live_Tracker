import 'dart:math' as math;

import 'package:coin_live_tracker/fetures/weather/presentation/ui/widgets/weather_card.dart';
import 'package:flutter/material.dart';

class WeatherAnimation extends StatefulWidget {
  final WeatherCondition condition;

  /// Width and height of the animation.
  final double size;

  const WeatherAnimation({super.key, required this.condition, this.size = 90});

  @override
  State<WeatherAnimation> createState() => _WeatherAnimationState();
}

class _WeatherAnimationState extends State<WeatherAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // One seamless loop. Every painter below only uses values that repeat
    // exactly once per loop, so there is no visible jump at the restart.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CustomPainter painter = switch (widget.condition) {
      WeatherCondition.sunny => _SunPainter(_controller),
      WeatherCondition.cloudy => _CloudyPainter(_controller),
      WeatherCondition.rainy => _RainPainter(_controller),
    };

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: RepaintBoundary(child: CustomPaint(painter: painter)),
    );
  }
}

// -----------------------------------------------------------------------------
// Shared helpers
// -----------------------------------------------------------------------------

const double _twoPi = math.pi * 2;

/// Draws a soft white cloud that fits in a box [width] wide and 0.6 * [width]
/// tall, with its top-left corner at [origin].
void _drawCloud(
  Canvas canvas,
  Offset origin,
  double width, {
  double opacity = 1,
}) {
  final h = width * 0.6;

  final path = Path()
    ..addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(origin.dx, origin.dy + h * 0.4, width, h * 0.6),
        Radius.circular(h * 0.3),
      ),
    )
    ..addOval(
      Rect.fromCircle(
        center: Offset(origin.dx + width * 0.32, origin.dy + h * 0.42),
        radius: h * 0.32,
      ),
    )
    ..addOval(
      Rect.fromCircle(
        center: Offset(origin.dx + width * 0.62, origin.dy + h * 0.35),
        radius: h * 0.4,
      ),
    );

  // Soft drop shadow.
  canvas.drawPath(
    path.shift(const Offset(0, 3)),
    Paint()
      ..color = Colors.black.withValues(alpha: 0.12 * opacity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
  );

  // White to pale blue body.
  canvas.drawPath(
    path,
    Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: opacity),
          const Color(0xFFD9E7FA).withValues(alpha: opacity),
        ],
      ).createShader(path.getBounds()),
  );
}

// -----------------------------------------------------------------------------
// Sunny: pulsing glow, slowly turning rays that breathe, warm gradient core
// -----------------------------------------------------------------------------

class _SunPainter extends CustomPainter {
  final Animation<double> t;

  _SunPainter(this.t) : super(repaint: t);

  static const _sun = Color(0xFFFFC857);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final w = size.width;
    final phase = t.value * _twoPi;
    final pulse = (math.sin(phase) + 1) / 2; // 0..1

    // Glow.
    final glowRadius = w * (0.42 + 0.06 * pulse);
    canvas.drawCircle(
      c,
      glowRadius,
      Paint()
        ..shader = RadialGradient(
          colors: [_sun.withValues(alpha: 0.45), _sun.withValues(alpha: 0)],
        ).createShader(Rect.fromCircle(center: c, radius: glowRadius)),
    );

    // Rays: 8 of them, the whole ring turns 45 degrees per loop (seamless
    // because the ring looks the same every 45 degrees).
    final rayPaint = Paint()
      ..color = _sun
      ..strokeWidth = w * 0.05
      ..strokeCap = StrokeCap.round;
    final rotation = t.value * math.pi / 4;

    for (var i = 0; i < 8; i++) {
      final angle = rotation + i * math.pi / 4;
      final breathe = (math.sin(phase + i * math.pi / 4) + 1) / 2;
      final inner = w * 0.31;
      final outer = inner + w * (0.06 + 0.06 * breathe);
      final dir = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(c + dir * inner, c + dir * outer, rayPaint);
    }

    // Core.
    final coreRadius = w * 0.22 * (1 + 0.04 * pulse);
    canvas.drawCircle(
      c,
      coreRadius,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [Color(0xFFFFEFA8), Color(0xFFFFC857), Color(0xFFFF9F0A)],
          stops: [0, 0.55, 1],
        ).createShader(Rect.fromCircle(center: c, radius: coreRadius)),
    );
  }

  @override
  bool shouldRepaint(_SunPainter oldDelegate) => false;
}

// -----------------------------------------------------------------------------
// Cloudy: two clouds drifting in opposite directions, bobbing gently
// -----------------------------------------------------------------------------

class _CloudyPainter extends CustomPainter {
  final Animation<double> t;

  _CloudyPainter(this.t) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final phase = t.value * _twoPi;
    final w = size.width;

    // Back cloud: smaller, a bit see-through, drifts the other way.
    _drawCloud(
      canvas,
      Offset(w * 0.46 - math.sin(phase) * 6, w * 0.16 + math.cos(phase) * 2),
      w * 0.46,
      opacity: 0.7,
    );

    // Front cloud.
    _drawCloud(
      canvas,
      Offset(
        w * 0.12 + math.sin(phase) * 7,
        w * 0.36 + math.sin(phase * 2) * 2,
      ),
      w * 0.68,
    );
  }

  @override
  bool shouldRepaint(_CloudyPainter oldDelegate) => false;
}

// -----------------------------------------------------------------------------
// Rainy: bobbing cloud with slanted raindrops that fall, fade in and fade out
// -----------------------------------------------------------------------------

class _RainPainter extends CustomPainter {
  final Animation<double> t;

  _RainPainter(this.t) : super(repaint: t);

  static const _drop = Color(0xFF8DD8FF);
  static const _dropCount = 6;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final phase = t.value * _twoPi;

    final cloudTop = w * 0.08 + math.sin(phase) * 1.5;
    _drawCloud(canvas, Offset(w * 0.16, cloudTop), w * 0.68);

    final dropPaint = Paint()
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;

    final startY = w * 0.52;
    final fallDistance = w * 0.38;

    for (var i = 0; i < _dropCount; i++) {
      // Each drop falls twice per loop; the offsets stagger them.
      final p = (t.value * 2 + i * 0.37) % 1;
      final x = w * (0.28 + i * 0.09) - p * 3;
      final y = startY + p * fallDistance;
      final alpha = math.sin(p * math.pi); // fades in, then out

      dropPaint.color = _drop.withValues(alpha: alpha);
      canvas.drawLine(Offset(x, y), Offset(x - 2.5, y + w * 0.09), dropPaint);
    }
  }

  @override
  bool shouldRepaint(_RainPainter oldDelegate) => false;
}
