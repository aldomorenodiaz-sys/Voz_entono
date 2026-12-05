import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'core/router/app_router.dart';
import 'core/router/routes.dart';
import 'core/theme/app_theme.dart';

/// Preferencia de tema (oscuro por defecto). Se guardará en disco más adelante.
final themeMode = ValueNotifier<ThemeMode>(ThemeMode.dark);

class VozEnTonoApp extends StatefulWidget {
  const VozEnTonoApp({super.key, this.initialLocation = Routes.splash});

  final String initialLocation;

  @override
  State<VozEnTonoApp> createState() => _VozEnTonoAppState();
}

class _VozEnTonoAppState extends State<VozEnTonoApp> {
  late final GoRouter _router = buildRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp.router(
        title: 'Voz en Tono',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: mode,
        routerConfig: _router,
      ),
    );
  }
}
