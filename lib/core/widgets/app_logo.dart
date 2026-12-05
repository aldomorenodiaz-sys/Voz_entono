import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Isotipo de Voz en Tono: una nota musical cuya plica es la aguja de un
/// afinador apuntando al centro (afinado). Se dibuja en vectores, así se ve
/// nítido en cualquier resolución.
class AppLogoMark extends StatelessWidget {
  const AppLogoMark({super.key, this.size = 64, this.withBackground = true});

  final double size;
  final bool withBackground;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Logo de Voz en Tono',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: _LogoPainter(withBackground)),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.withBackground);

  final bool withBackground;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 1024;
    canvas.scale(s);
    const full = Rect.fromLTWH(0, 0, 1024, 1024);

    if (withBackground) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(full, const Radius.circular(232)),
        Paint()..shader = AppColors.brandGradient.createShader(full),
      );
    }

    double rad(double deg) => deg * math.pi / 180;
    const c = Offset(540, 600);
    const r = 330.0;

    // Arco del medidor
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      rad(-158),
      rad(136),
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.38)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 34
        ..strokeCap = StrokeCap.round,
    );

    // Marcas
    final tick = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;
    for (final a in [140.0, 118.0, 62.0, 40.0]) {
      Offset p(double rr) =>
          Offset(c.dx + rr * math.cos(rad(a)), c.dy - rr * math.sin(rad(a)));
      canvas.drawLine(p(r - 58), p(r - 20), tick);
    }

    // Objetivo afinado
    canvas.drawCircle(
      Offset(c.dx, c.dy - r - 80),
      34,
      Paint()..color = AppColors.mint,
    );

    // Plica / aguja
    canvas.drawLine(
      Offset(c.dx, c.dy - r + 30),
      Offset(c.dx, 735),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 54
        ..strokeCap = StrokeCap.round,
    );

    // Cabeza de nota
    canvas.save();
    canvas.translate(452, 752);
    canvas.rotate(rad(-24));
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 240, height: 176),
      Paint()..color = Colors.white,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) =>
      old.withBackground != withBackground;
}

/// Logotipo completo: isotipo + nombre (+ lema opcional).
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.markSize = 44,
    this.showTagline = false,
    this.vertical = false,
    this.fontSize,
  });

  final double markSize;
  final bool showTagline;
  final bool vertical;
  final double? fontSize;

  static const name = 'Voz en Tono';
  static const tagline = 'Afina tu voz. Canta con confianza.';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fs = fontSize ?? markSize * 0.55;
    final word = AppWordmark(fontSize: fs);
    final tag = Text(
      tagline,
      textAlign: vertical ? TextAlign.center : TextAlign.start,
      style: TextStyle(
        fontFamily: AppTheme.bodyFont,
        fontSize: fs * 0.42,
        color: scheme.onSurfaceVariant,
        letterSpacing: 0.2,
      ),
    );

    if (vertical) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppLogoMark(size: markSize),
          SizedBox(height: markSize * 0.22),
          word,
          if (showTagline) ...[SizedBox(height: fs * 0.3), tag],
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppLogoMark(size: markSize),
        SizedBox(width: markSize * 0.28),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [word, if (showTagline) tag],
          ),
        ),
      ],
    );
  }
}

/// Nombre "Voz en Tono" con "Tono" en el degradado de marca.
class AppWordmark extends StatelessWidget {
  const AppWordmark({super.key, this.fontSize = 24});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: AppTheme.displayFont,
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      letterSpacing: -fontSize * 0.02,
      height: 1.1,
      color: Theme.of(context).colorScheme.onSurface,
    );
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          const TextSpan(text: 'Voz en '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: AppColors.brandGradient.createShader,
              child: Text('Tono', style: style),
            ),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      semanticsLabel: AppLogo.name,
    );
  }
}
