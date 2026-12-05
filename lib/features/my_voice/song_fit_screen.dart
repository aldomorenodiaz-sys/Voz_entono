import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';

class SongFitScreen extends StatelessWidget {
  const SongFitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return AppPage(
      title: '¿Me queda esta canción?',
      subtitle:
          'Hazla sonar o elige su tonalidad. Te decimos si está en tu rango y a qué tono bajarla o subirla.',
      maxWidth: 820,
      children: [
        const PreviewBanner(),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => showComingSoon(context, 'El análisis de canciones'),
          icon: const Icon(Icons.hearing_rounded),
          label: const Text('Escuchar la canción'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () =>
              showComingSoon(context, 'Elegir la tonalidad a mano'),
          icon: const Icon(Icons.tune_rounded),
          label: const Text('Indicar nota más grave y más aguda'),
        ),
        const SizedBox(height: 28),
        const SectionHeader('Así se verá el resultado'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const FeatureIcon(
                      Icons.check_circle_rounded,
                      AppColors.mint,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Te queda bajándola 2 semitonos',
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            'Original en La mayor · Para ti: Sol mayor',
                            style: muted,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Rango de la canción vs. tu rango',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                _Bars(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Ejemplo ilustrativo. Necesitas hacer primero el test de tipo de voz.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Bars extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final track = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget bar(double start, double end, Color c, String label) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, cons) {
                return Stack(
                  children: [
                    Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: track,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    Positioned(
                      left: cons.maxWidth * start,
                      width: cons.maxWidth * (end - start),
                      child: Container(
                        height: 12,
                        decoration: BoxDecoration(
                          color: c,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
    return Column(
      children: [
        bar(0.15, 0.72, AppColors.violetLight, 'Tu voz'),
        bar(0.25, 0.80, AppColors.coral.withValues(alpha: 0.8), 'Original'),
        bar(0.17, 0.72, AppColors.mint, 'Ajustada'),
      ],
    );
  }
}
