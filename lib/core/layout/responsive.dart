import 'package:material_ui/material_ui.dart';

import 'breakpoints.dart';

/// Centra el contenido con un ancho máximo y márgenes según la pantalla.
class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.padTop = true,
  });

  final Widget child;
  final double maxWidth;
  final bool padTop;

  @override
  Widget build(BuildContext context) {
    final gutter = context.windowSize.gutter;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.fromLTRB(gutter, padTop ? 8 : 0, gutter, 32),
          child: child,
        ),
      ),
    );
  }
}

/// Elige un widget según el ancho disponible (no el de la pantalla).
class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
  });

  final WidgetBuilder compact;
  final WidgetBuilder? medium;
  final WidgetBuilder? expanded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final size = WindowSize.fromWidth(c.maxWidth);
        return switch (size) {
          WindowSize.compact => compact(context),
          WindowSize.medium => (medium ?? compact)(context),
          WindowSize.expanded => (expanded ?? medium ?? compact)(context),
        };
      },
    );
  }
}

/// Cuadrícula que ajusta columnas al ancho disponible.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minItemWidth = 260,
    this.spacing = 16,
    this.maxColumns = 4,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double spacing;
  final int maxColumns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = ((c.maxWidth + spacing) / (minItemWidth + spacing))
            .floor()
            .clamp(1, maxColumns);
        final itemWidth = (c.maxWidth - spacing * (cols - 1)) / cols;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}
