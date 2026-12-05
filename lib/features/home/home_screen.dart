import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/layout/responsive.dart';
import '../../core/router/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/common.dart';
import '../feature_catalog.dart';
import '../warmup/streak_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Buenos días';
    if (h < 19) return 'Buenas tardes';
    return 'Buenas noches';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = context.windowSize;

    final hero = _HeroCard(onTap: () => context.go(Routes.tuner));
    final streak = StreakCard(onStart: () => context.go(Routes.warmup));

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: size.isCompact
            ? const AppLogo(markSize: 34)
            : Text(_greeting(), style: theme.textTheme.headlineSmall),
        actions: [
          IconButton(
            tooltip: 'Notificaciones',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          if (size.isCompact)
            IconButton(
              tooltip: 'Ajustes',
              onPressed: () => context.go(Routes.settings),
              icon: const Icon(Icons.settings_outlined),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (size.isCompact) ...[
                Text(_greeting(), style: theme.textTheme.headlineSmall),
                const SizedBox(height: 4),
              ],
              Text(
                '¿Listo para cantar hoy?',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              if (size.isCompact) ...[
                hero,
                const SizedBox(height: 16),
                streak,
              ] else
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 3, child: hero),
                      const SizedBox(width: 16),
                      Expanded(flex: 2, child: streak),
                    ],
                  ),
                ),
              const SizedBox(height: 28),
              const SectionHeader('Todo lo que puedes hacer'),
              if (size.isCompact)
                Column(
                  children: [
                    for (final f in Features.all) ...[
                      FeatureCard(f, dense: true),
                      const SizedBox(height: 12),
                    ],
                  ],
                )
              else
                ResponsiveGrid(
                  minItemWidth: 240,
                  maxColumns: 3,
                  children: [for (final f in Features.all) FeatureCard(f)],
                ),
              const SizedBox(height: 28),
              const _TipCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: const BoxDecoration(gradient: AppColors.brandGradient),
        constraints: const BoxConstraints(minHeight: 200),
        child: Stack(
          children: [
            Positioned(
              right: -40,
              bottom: -50,
              child: Opacity(
                opacity: 0.18,
                child: const AppLogoMark(size: 220, withBackground: false),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Afinador en vivo',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Canta y mira tu nota al instante',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Te decimos si vas alto, bajo o justo en el tono.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.violet,
                    ),
                    onPressed: onTap,
                    icon: const Icon(Icons.mic_rounded),
                    label: const Text('Empezar a afinar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FeatureIcon(
              Icons.lightbulb_rounded,
              AppColors.amber,
              size: 44,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Consejo del día', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Antes de cantar, haz 2 minutos de vibración de labios (lip trill). '
                    'Relaja la garganta y te ayuda a afinar mejor desde la primera nota.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
