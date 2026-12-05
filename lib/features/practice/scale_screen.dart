import 'package:flutter/material.dart';

import '../../core/layout/responsive.dart';
import '../../core/music/notes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';
import '../../core/widgets/piano.dart';

class ScaleScreen extends StatefulWidget {
  const ScaleScreen({super.key});

  @override
  State<ScaleScreen> createState() => _ScaleScreenState();
}

class _ScaleScreenState extends State<ScaleScreen> {
  int _tonic = 0;
  ScaleType _type = ScaleType.major;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notes = scaleNotes(_tonic, _type);
    final keyName = '${noteName(_tonic)} ${_type.label}';

    final detect = Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FeatureIcon(Icons.hearing_rounded, AppColors.sky),
            const SizedBox(height: 16),
            Text('Detectar tonalidad', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Pon la canción cerca del teléfono. La app escucha unos segundos y te dice en qué tono está.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () =>
                  showComingSoon(context, 'La detección de tonalidad'),
              icon: const Icon(Icons.mic_rounded),
              label: const Text('Escuchar canción'),
            ),
          ],
        ),
      ),
    );

    final picker = Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('O elige la tonalidad', style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            ChoiceChips(
              options: [for (var i = 0; i < 12; i++) noteName(i)],
              selected: _tonic,
              onSelected: (i) => setState(() => _tonic = i),
            ),
            const SizedBox(height: 16),
            SegmentedButton<ScaleType>(
              segments: [
                for (final t in ScaleType.values)
                  ButtonSegment(value: t, label: Text('Escala ${t.label}')),
              ],
              selected: {_type},
              onSelectionChanged: (s) => setState(() => _type = s.first),
            ),
          ],
        ),
      ),
    );

    return AppPage(
      title: 'Modo escala',
      subtitle:
          'Canta sobre la canción y la app te avisa cuando te sales de la escala.',
      children: [
        const PreviewBanner(),
        const SizedBox(height: 20),
        AdaptiveLayout(
          compact: (_) =>
              Column(children: [detect, const SizedBox(height: 16), picker]),
          medium: (_) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: detect),
              const SizedBox(width: 16),
              Expanded(child: picker),
            ],
          ),
        ),
        const SizedBox(height: 28),
        SectionHeader('Notas de $keyName'),
        PianoKeyboard(
          highlighted: notes.toSet(),
          tonic: _tonic,
          accent: AppColors.sky,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < notes.length; i++)
              Chip(
                avatar: CircleAvatar(
                  backgroundColor: AppColors.sky.withValues(alpha: 0.2),
                  child: Text(
                    '${i + 1}',
                    style: const TextStyle(fontSize: 11, color: AppColors.sky),
                  ),
                ),
                label: Text(noteName(notes[i])),
              ),
          ],
        ),
      ],
    );
  }
}
