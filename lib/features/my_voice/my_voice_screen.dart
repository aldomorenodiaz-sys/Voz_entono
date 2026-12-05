import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/layout/responsive.dart';
import '../../core/router/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';
import '../feature_catalog.dart';

/// Perfil vocal: rango, tipo de voz y herramientas relacionadas.
class MyVoiceScreen extends StatelessWidget {
  const MyVoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppPage(
      title: 'Mi voz',
      subtitle: 'Conoce tu rango y encuentra canciones que te queden.',
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.brandGradient,
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tipo de voz: sin definir',
                            style: theme.textTheme.titleLarge,
                          ),
                          Text(
                            'Haz el test para conocer tu rango',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _RangeBar(),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => context.go(Routes.voiceTest),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Hacer el test'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader('Herramientas'),
        ResponsiveGrid(
          minItemWidth: 300,
          maxColumns: 2,
          children: [for (final f in Features.myVoice) FeatureCard(f)],
        ),
      ],
    );
  }
}

class _RangeBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tu rango', style: theme.textTheme.labelLarge),
        const SizedBox(height: 10),
        Container(
          height: 12,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text('Grave: —', style: muted),
            const Spacer(),
            Text('Aguda: —', style: muted),
          ],
        ),
      ],
    );
  }
}
