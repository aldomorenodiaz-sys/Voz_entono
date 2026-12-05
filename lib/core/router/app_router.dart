import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/home_screen.dart';
import '../../features/my_voice/my_voice_screen.dart';
import '../../features/my_voice/song_fit_screen.dart';
import '../../features/my_voice/voice_test_screen.dart';
import '../../features/practice/harmony_screen.dart';
import '../../features/practice/practice_screen.dart';
import '../../features/practice/scale_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/tuner/tuner_screen.dart';
import '../../features/warmup/warmup_screen.dart';
import 'routes.dart';

GoRouter buildRouter({String initialLocation = Routes.splash}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => AppShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: Routes.tuner, builder: (_, _) => const TunerScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.practice,
              builder: (_, _) => const PracticeScreen(),
              routes: [
                GoRoute(path: 'escala', builder: (_, _) => const ScaleScreen()),
                GoRoute(
                  path: 'voces',
                  builder: (_, _) => const HarmonyScreen(),
                ),
                GoRoute(
                  path: 'calentamiento',
                  builder: (_, _) => const WarmupScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.myVoice,
              builder: (_, _) => const MyVoiceScreen(),
              routes: [
                GoRoute(
                  path: 'test',
                  builder: (_, _) => const VoiceTestScreen(),
                ),
                GoRoute(
                  path: 'cancion',
                  builder: (_, _) => const SongFitScreen(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (_, _) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Página no encontrada: ${state.uri}'))),
);
