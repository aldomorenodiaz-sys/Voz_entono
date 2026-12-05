import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Color según la desviación en cents.
Color centsColor(double? cents) {
  if (cents == null) return AppColors.violetLight;
  final c = cents.abs();
  if (c <= 5) return AppColors.mint;
  if (c <= 20) return AppColors.amber;
  return AppColors.coral;
}

/// Medidor semicircular de -50 a +50 cents.
class CentsGauge extends StatelessWidget {
  const CentsGauge({super.key, required this.cents});

  /// null = sin señal.
  final double? cents;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: 2,
      child: CustomPaint(
        painter: _GaugePainter(
          cents: cents,
          track: scheme.surfaceContainerHighest,
          tick: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  _GaugePainter({required this.cents, required this.track, required this.tick});

  final double? cents;
  final Color track;
  final Color tick;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.045;
    final center = Offset(size.width / 2, size.height - stroke);
    final r = math.min(size.width / 2, size.height) - stroke * 3;
    final rect = Rect.fromCircle(center: center, radius: r);

    double angle(double c) => math.pi + (c.clamp(-50, 50) + 50) / 100 * math.pi;

    Paint arc(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, math.pi, math.pi, false, arc(track));
    canvas.drawArc(
      rect,
      angle(-20),
      angle(20) - angle(-20),
      false,
      arc(AppColors.amber.withValues(alpha: 0.35))..strokeCap = StrokeCap.butt,
    );
    canvas.drawArc(
      rect,
      angle(-5),
      angle(5) - angle(-5),
      false,
      arc(AppColors.mint)..strokeCap = StrokeCap.butt,
    );

    // Marcas cada 10 cents
    for (var c = -50; c <= 50; c += 10) {
      final a = angle(c.toDouble());
      final major = c % 50 == 0 || c == 0;
      final inner = r - stroke * (major ? 2.4 : 1.8);
      final outer = r - stroke * 1.0;
      canvas.drawLine(
        center + Offset(math.cos(a), math.sin(a)) * inner,
        center + Offset(math.cos(a), math.sin(a)) * outer,
        Paint()
          ..color = tick.withValues(alpha: major ? 0.8 : 0.4)
          ..strokeWidth = major ? 3 : 2
          ..strokeCap = StrokeCap.round,
      );
    }

    // Etiquetas
    final labelStyle = TextStyle(
      color: tick,
      fontSize: size.width * 0.032,
      fontWeight: FontWeight.w600,
    );
    for (final (c, s) in [(-50.0, '-50'), (0.0, '0'), (50.0, '+50')]) {
      final a = angle(c);
      final tp = TextPainter(
        text: TextSpan(text: s, style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      final p =
          center +
          Offset(math.cos(a), math.sin(a)) * (r + stroke * 1.9) +
          Offset(0, c == 0 ? 0 : -tp.height * 0.2);
      tp.paint(canvas, p - Offset(tp.width / 2, tp.height / 2));
    }

    // Aguja
    final color = centsColor(cents);
    final a = angle(cents ?? 0);
    final tip = center + Offset(math.cos(a), math.sin(a)) * (r - stroke * 0.2);
    canvas.drawLine(
      center,
      tip,
      Paint()
        ..color = cents == null ? tick.withValues(alpha: 0.3) : color
        ..strokeWidth = stroke * 0.42
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      center,
      stroke * 0.9,
      Paint()..color = cents == null ? tick.withValues(alpha: 0.3) : color,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.cents != cents || old.track != track || old.tick != tick;
}
