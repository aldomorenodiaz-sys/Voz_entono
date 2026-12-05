import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';

class _Dest {
  const _Dest(this.label, this.icon, this.selectedIcon);
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const _destinations = [
  _Dest('Inicio', Icons.home_outlined, Icons.home_rounded),
  _Dest('Afinador', Icons.graphic_eq_outlined, Icons.graphic_eq_rounded),
  _Dest('Practicar', Icons.music_note_outlined, Icons.music_note_rounded),
  _Dest('Mi voz', Icons.person_outline_rounded, Icons.person_rounded),
  _Dest('Ajustes', Icons.settings_outlined, Icons.settings_rounded),
];

/// Estructura con menú: barra inferior en móvil, riel en tablet y
/// barra lateral con logo en escritorio.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _go(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final size = context.windowSize;
    if (size.isCompact) {
      return Scaffold(
        body: shell,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: _go,
            destinations: [
              for (final d in _destinations)
                NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: d.label,
                ),
            ],
          ),
        ),
      );
    }

    final extended = size.isExpanded;
    return Scaffold(
      body: Row(
        children: [
          _SideNav(
            extended: extended,
            selected: shell.currentIndex,
            onSelect: _go,
          ),
          VerticalDivider(
            width: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          Expanded(child: shell),
        ],
      ),
    );
  }
}

class _SideNav extends StatelessWidget {
  const _SideNav({
    required this.extended,
    required this.selected,
    required this.onSelect,
  });

  final bool extended;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rail = NavigationRail(
      extended: extended,
      minExtendedWidth: 248,
      selectedIndex: selected,
      onDestinationSelected: onSelect,
      labelType: extended
          ? NavigationRailLabelType.none
          : NavigationRailLabelType.all,
      leading: Padding(
        padding: EdgeInsets.fromLTRB(extended ? 20 : 0, 20, 0, 28),
        child: extended
            ? const SizedBox(width: 208, child: AppLogo(markSize: 40))
            : const AppLogoMark(size: 44),
      ),
      destinations: [
        for (final d in _destinations)
          NavigationRailDestination(
            icon: Icon(d.icon),
            selectedIcon: Icon(d.selectedIcon),
            label: Text(d.label),
            padding: const EdgeInsets.symmetric(vertical: 4),
          ),
      ],
    );
    return SizedBox(
      width: extended ? 248 : 80,
      child: ColoredBox(
        color:
            theme.navigationRailTheme.backgroundColor ??
            theme.colorScheme.surface,
        child: Column(
          children: [
            Expanded(child: rail),
            if (extended)
              Padding(
                padding: const EdgeInsets.all(20),
                child: _StreakMini(theme: theme),
              ),
          ],
        ),
      ),
    );
  }
}

class _StreakMini extends StatelessWidget {
  const _StreakMini({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.surfaceContainerHigh,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.local_fire_department_rounded,
            color: Color(0xFFFF8A4C),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Racha: 0 días', style: theme.textTheme.titleSmall),
                Text(
                  'Calienta hoy para empezar',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.mint,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
