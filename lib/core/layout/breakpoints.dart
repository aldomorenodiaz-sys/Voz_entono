import 'package:flutter/widgets.dart';

/// Tamaños de ventana según Material 3.
enum WindowSize {
  /// Teléfonos en vertical (< 600 dp).
  compact,

  /// Teléfonos en horizontal y tablets pequeñas (600–1023 dp).
  medium,

  /// Tablets grandes, plegables abiertos y escritorio (≥ 1024 dp).
  expanded;

  static WindowSize fromWidth(double width) {
    if (width < 600) return WindowSize.compact;
    if (width < 1024) return WindowSize.medium;
    return WindowSize.expanded;
  }

  bool get isCompact => this == WindowSize.compact;
  bool get isMedium => this == WindowSize.medium;
  bool get isExpanded => this == WindowSize.expanded;

  /// Margen horizontal de las páginas.
  double get gutter => switch (this) {
    WindowSize.compact => 20,
    WindowSize.medium => 32,
    WindowSize.expanded => 40,
  };
}

extension WindowSizeContext on BuildContext {
  WindowSize get windowSize =>
      WindowSize.fromWidth(MediaQuery.sizeOf(this).width);
}
