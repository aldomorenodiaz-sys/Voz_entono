import 'package:material_ui/material_ui.dart';

import '../../core/layout/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';

class _VoiceType {
  const _VoiceType(this.name, this.range);
  final String name;
  final String range;
}

const _types = [
  _VoiceType('Bajo', 'Mi2 – Mi4'),
  _VoiceType('Barítono', 'La2 – La4'),
  _VoiceType('Tenor', 'Do3 – Do5'),
  _VoiceType('Contralto', 'Fa3 – Fa5'),
  _VoiceType('Mezzosoprano', 'La3 – La5'),
  _VoiceType('Soprano', 'Do4 – Do6'),
];

class VoiceTestScreen extends StatelessWidget {
  const VoiceTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const steps = [
      (
        'Nota cómoda',
        'Canta una "a" en la nota que te salga natural.',
        Icons.mic_none_rounded,
      ),
      (
        'Tu nota más grave',
        'Baja poco a poco sin forzar.',
        Icons.south_rounded,
      ),
      (
        'Tu nota más aguda',
        'Sube poco a poco sin gritar.',
        Icons.north_rounded,
      ),
      (
        'Resultado',
        'Te mostramos tu rango y tu tipo de voz.',
        Icons.emoji_events_rounded,
      ),
    ];

    return AppPage(
      title: 'Test de tipo de voz',
      subtitle: 'En unos 2 minutos sabrás tu rango y qué tipo de voz tienes.',
      children: [
        const PreviewBanner(),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                for (var i = 0; i < steps.length; i++)
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.amber.withValues(alpha: 0.16),
                      foregroundColor: AppColors.amber,
                      child: Text('${i + 1}'),
                    ),
                    title: Text(steps[i].$1),
                    subtitle: Text(steps[i].$2),
                    trailing: Icon(
                      steps[i].$3,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => showComingSoon(context, 'El test de voz'),
          icon: const Icon(Icons.mic_rounded),
          label: const Text('Empezar test'),
        ),
        const SizedBox(height: 32),
        const SectionHeader('Tipos de voz'),
        ResponsiveGrid(
          minItemWidth: 170,
          spacing: 12,
          maxColumns: 6,
          children: [
            for (final t in _types)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.name, style: theme.textTheme.titleSmall),
                      const SizedBox(height: 4),
                      Text(
                        t.range,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
