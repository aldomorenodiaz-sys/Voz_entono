import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

const _days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

/// Tarjeta de racha semanal del calentamiento.
class StreakCard extends StatelessWidget {
  const StreakCard({
    super.key,
    this.streakDays = 0,
    this.doneDays = const {},
    this.onStart,
  });

  final int streakDays;
  final Set<int> doneDays; // 0 = lunes
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final today = DateTime.now().weekday - 1;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.local_fire_department_rounded,
                  color: Color(0xFFFF8A4C),
                  size: 28,
                ),
                const SizedBox(width: 8),
                Text('$streakDays', style: theme.textTheme.headlineMedium),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    streakDays == 1 ? 'día de racha' : 'días de racha',
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: _DayDot(
                      label: _days[i],
                      done: doneDays.contains(i),
                      today: i == today,
                    ),
                  ),
              ],
            ),
            if (onStart != null) ...[
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onStart,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Calentar 10 min'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({required this.label, required this.done, required this.today});
  final String label;
  final bool done;
  final bool today;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 36),
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: done ? AppColors.brandGradient : null,
                color: done ? null : scheme.surfaceContainerHigh,
                border: today && !done
                    ? Border.all(color: scheme.primary, width: 2)
                    : null,
              ),
              child: done
                  ? const FittedBox(
                      child: Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(Icons.check_rounded, color: Colors.white),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: today ? scheme.onSurface : scheme.onSurfaceVariant,
            fontWeight: today ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
