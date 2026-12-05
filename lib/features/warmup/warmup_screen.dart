import 'package:flutter/material.dart';

import '../../core/layout/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common.dart';
import 'streak_card.dart';

class _Exercise {
  const _Exercise(this.title, this.detail, this.minutes, this.icon);
  final String title;
  final String detail;
  final int minutes;
  final IconData icon;
}

const _routine = [
  _Exercise(
    'Respiración',
    'Inhala 4 s, sostén 4 s, exhala 8 s',
    2,
    Icons.air_rounded,
  ),
  _Exercise(
    'Vibración de labios',
    'Lip trill subiendo y bajando',
    2,
    Icons.waves_rounded,
  ),
  _Exercise(
    'Sirena',
    'De tu nota más grave a la más aguda',
    2,
    Icons.show_chart_rounded,
  ),
  _Exercise(
    'Escala de 5 notas',
    'Do-Re-Mi-Fa-Sol-Fa-Mi-Re-Do',
    2,
    Icons.stairs_rounded,
  ),
  _Exercise(
    'Arpegios',
    'Do-Mi-Sol-Do con vocal "a"',
    2,
    Icons.auto_graph_rounded,
  ),
];

class WarmupScreen extends StatelessWidget {
  const WarmupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _routine.fold<int>(0, (a, e) => a + e.minutes);

    final list = Card(
      child: Column(
        children: [
          for (var i = 0; i < _routine.length; i++) ...[
            if (i > 0) const Divider(indent: 20, endIndent: 20),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 6,
              ),
              leading: FeatureIcon(
                _routine[i].icon,
                AppColors.violetLight,
                size: 44,
              ),
              title: Text(_routine[i].title),
              subtitle: Text(_routine[i].detail),
              trailing: Text(
                '${_routine[i].minutes} min',
                style: theme.textTheme.labelLarge,
              ),
            ),
          ],
        ],
      ),
    );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const StreakCard(),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => showComingSoon(context, 'El calentamiento guiado'),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text('Empezar rutina · $total min'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => showComingSoon(context, 'El recordatorio diario'),
          icon: const Icon(Icons.alarm_rounded),
          label: const Text('Recordármelo cada día'),
        ),
      ],
    );

    return AppPage(
      title: 'Calentamiento diario',
      subtitle:
          'Una rutina corta para cuidar tu voz. Hazla cada día y no pierdas tu racha.',
      children: [
        AdaptiveLayout(
          compact: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              side,
              const SizedBox(height: 24),
              const SectionHeader('Rutina de hoy'),
              list,
            ],
          ),
          expanded: (_) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [const SectionHeader('Rutina de hoy'), list],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.only(top: 52),
                  child: side,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
