import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/common.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _latin = true;
  bool _reminder = true;
  bool _sounds = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget group(String title, List<Widget> tiles) => Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              title.toUpperCase(),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < tiles.length; i++) ...[
                  if (i > 0) const Divider(indent: 56),
                  tiles[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );

    return AppPage(
      title: 'Ajustes',
      maxWidth: 760,
      children: [
        group('Afinación', [
          SwitchListTile(
            secondary: const Icon(Icons.music_note_rounded),
            title: const Text('Notación Do Re Mi'),
            subtitle: Text(_latin ? 'Do, Re, Mi…' : 'C, D, E…'),
            value: _latin,
            onChanged: (v) => setState(() => _latin = v),
          ),
          const ListTile(
            leading: Icon(Icons.tune_rounded),
            title: Text('Referencia La4'),
            trailing: Text('440 Hz'),
          ),
          const ListTile(
            leading: Icon(Icons.mic_none_rounded),
            title: Text('Sensibilidad del micrófono'),
            trailing: Text('Automática'),
          ),
        ]),
        group('Apariencia', [
          ValueListenableBuilder(
            valueListenable: themeMode,
            builder: (context, mode, _) => ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: const Text('Tema'),
              trailing: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode_rounded),
                    tooltip: 'Claro',
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode_rounded),
                    tooltip: 'Oscuro',
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: Icon(Icons.brightness_auto_rounded),
                    tooltip: 'Sistema',
                  ),
                ],
                selected: {mode},
                onSelectionChanged: (s) => themeMode.value = s.first,
              ),
            ),
          ),
        ]),
        group('Práctica', [
          SwitchListTile(
            secondary: const Icon(Icons.alarm_rounded),
            title: const Text('Recordatorio de calentamiento'),
            subtitle: const Text('Todos los días a las 19:00'),
            value: _reminder,
            onChanged: (v) => setState(() => _reminder = v),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.volume_up_rounded),
            title: const Text('Sonidos de guía'),
            value: _sounds,
            onChanged: (v) => setState(() => _sounds = v),
          ),
        ]),
        group('Cuenta y privacidad', [
          ListTile(
            leading: const Icon(Icons.workspace_premium_outlined),
            title: const Text('Quitar anuncios'),
            subtitle: const Text('Nunca mostramos anuncios mientras cantas'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => showComingSoon(context, 'La versión sin anuncios'),
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline_rounded),
            title: Text('Privacidad'),
            subtitle: Text('El audio se procesa en tu teléfono, no se sube'),
          ),
        ]),
        group('Acerca de', [
          ListTile(
            leading: const AppLogoMark(size: 28),
            title: const Text(AppLogo.name),
            subtitle: const Text('Versión 0.1.0'),
            onTap: () => showLicensePage(
              context: context,
              applicationName: AppLogo.name,
              applicationVersion: '0.1.0',
              applicationIcon: const Padding(
                padding: EdgeInsets.all(12),
                child: AppLogoMark(size: 64),
              ),
            ),
          ),
        ]),
      ],
    );
  }
}
