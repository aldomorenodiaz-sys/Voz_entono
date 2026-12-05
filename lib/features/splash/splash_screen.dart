import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/router/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';

/// Pantalla de bienvenida con el logo y el nombre de la app.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2400),
  });

  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..forward();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration + const Duration(milliseconds: 200), () {
      if (mounted) context.go(Routes.home);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = context.windowSize;
    final markSize = switch (size) {
      WindowSize.compact => 112.0,
      WindowSize.medium => 136.0,
      WindowSize.expanded => 152.0,
    };

    final mark = CurvedAnimation(
      parent: _c,
      curve: const Interval(0, 0.45, curve: Curves.easeOutBack),
    );
    final text = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.25, 0.65, curve: Curves.easeOut),
    );
    final bar = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.35, 1, curve: Curves.easeInOut),
    );

    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: Theme.of(
          context,
        ).colorScheme.copyWith(onSurface: Colors.white),
      ),
      child: Scaffold(
        backgroundColor: AppColors.ink,
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.25),
              radius: 1.1,
              colors: [Color(0xFF2A1D66), AppColors.ink],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ScaleTransition(
                    scale: Tween(begin: 0.6, end: 1.0).animate(mark),
                    child: FadeTransition(
                      opacity: mark,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(markSize * 0.227),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.violet.withValues(alpha: 0.55),
                              blurRadius: markSize * 0.6,
                              spreadRadius: -markSize * 0.1,
                              offset: Offset(0, markSize * 0.15),
                            ),
                          ],
                        ),
                        child: AppLogoMark(size: markSize),
                      ),
                    ),
                  ),
                  SizedBox(height: markSize * 0.3),
                  FadeTransition(
                    opacity: text,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(text),
                      child: Column(
                        children: [
                          AppWordmark(fontSize: markSize * 0.36),
                          const SizedBox(height: 10),
                          Text(
                            AppLogo.tagline,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: 140,
                    child: AnimatedBuilder(
                      animation: bar,
                      builder: (context, _) => ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: bar.value,
                          minHeight: 4,
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          valueColor: const AlwaysStoppedAnimation(
                            AppColors.mint,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
