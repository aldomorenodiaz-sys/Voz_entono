import 'package:flutter/material.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/music/notes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';

/// Primera y segunda voz: muestra qué nota cantar para armonizar.
class HarmonyScreen extends StatefulWidget {
  const HarmonyScreen({super.key});

  @override
  State<HarmonyScreen> createState() => _HarmonyScreenState();
}

class _HarmonyScreenState extends State<HarmonyScreen> {
  int _tonic = 7; // Sol
  ScaleType _type = ScaleType.major;
  HarmonyInterval _interval = HarmonyInterval.thirdUp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = scaleNotes(_tonic, _type);
    final second = harmonyFor(scale, _interval);
    final compact = context.windowSize.isCompact;

    return AppPage(
      title: 'Primera y segunda voz',
      subtitle:
          'Elige el tono y el intervalo. Mientras la canción suena, la app te marca en vivo la nota de tu segunda voz.',
      children: [
        const PreviewBanner(),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tonalidad', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                ChoiceChips(
                  options: [for (var i = 0; i < 12; i++) noteName(i)],
                  selected: _tonic,
                  onSelected: (i) => setState(() => _tonic = i),
                ),
                const SizedBox(height: 12),
                SegmentedButton<ScaleType>(
                  segments: [
                    for (final t in ScaleType.values)
                      ButtonSegment(value: t, label: Text(t.label)),
                  ],
                  selected: {_type},
                  onSelectionChanged: (s) => setState(() => _type = s.first),
                ),
                const SizedBox(height: 24),
                Text(
                  'Tu segunda voz canta una…',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ChoiceChips(
                  options: [for (final h in HarmonyInterval.values) h.label],
                  selected: _interval.index,
                  onSelected: (i) =>
                      setState(() => _interval = HarmonyInterval.values[i]),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        SectionHeader('Mapa de armonía en ${noteName(_tonic)} ${_type.label}'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: compact
                ? Column(
                    children: [
                      for (var i = 0; i < scale.length; i++)
                        _PairRow(
                          melody: scale[i],
                          harmony: second[i],
                          degree: i + 1,
                        ),
                    ],
                  )
                : Row(
                    children: [
                      const _LaneLabels(),
                      for (var i = 0; i < scale.length; i++)
                        Expanded(
                          child: _PairColumn(
                            melody: scale[i],
                            harmony: second[i],
                            degree: i + 1,
                          ),
                        ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () => showComingSoon(context, 'La guía en vivo'),
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Text('Practicar con una canción'),
        ),
      ],
    );
  }
}

class _NotePill extends StatelessWidget {
  const _NotePill(this.pc, this.color);
  final int pc;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    constraints: const BoxConstraints(minWidth: 56),
    alignment: Alignment.center,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: color.withValues(alpha: 0.5)),
    ),
    child: Text(
      noteName(pc),
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: color,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _PairRow extends StatelessWidget {
  const _PairRow({
    required this.melody,
    required this.harmony,
    required this.degree,
  });
  final int melody, harmony, degree;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text('$degree', style: TextStyle(color: muted)),
          ),
          Expanded(child: _NotePill(melody, AppColors.violetLight)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Icon(Icons.arrow_forward_rounded, color: muted, size: 18),
          ),
          Expanded(child: _NotePill(harmony, AppColors.pink)),
        ],
      ),
    );
  }
}

class _PairColumn extends StatelessWidget {
  const _PairColumn({
    required this.melody,
    required this.harmony,
    required this.degree,
  });
  final int melody, harmony, degree;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Text('$degree', style: TextStyle(color: muted)),
          const SizedBox(height: 8),
          _NotePill(harmony, AppColors.pink),
          const SizedBox(height: 8),
          _NotePill(melody, AppColors.violetLight),
        ],
      ),
    );
  }
}

class _LaneLabels extends StatelessWidget {
  const _LaneLabels();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge;
    return SizedBox(
      width: 110,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Grado', style: style),
          const SizedBox(height: 18),
          Text('2ª voz (tú)', style: style?.copyWith(color: AppColors.pink)),
          const SizedBox(height: 30),
          Text('1ª voz', style: style?.copyWith(color: AppColors.violetLight)),
        ],
      ),
    );
  }
}
