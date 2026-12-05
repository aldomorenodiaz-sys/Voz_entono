import 'package:material_ui/material_ui.dart';

import '../core/router/routes.dart';
import '../core/theme/app_colors.dart';

/// Funciones de la fase 1, con su texto, icono, color y ruta.
class AppFeature {
  const AppFeature({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;
}

abstract final class Features {
  static const tuner = AppFeature(
    title: 'Afinador de voz',
    subtitle: 'Ve tu nota en vivo y si vas alto o bajo',
    icon: Icons.graphic_eq_rounded,
    color: AppColors.violetLight,
    route: Routes.tuner,
  );
  static const scale = AppFeature(
    title: 'Modo escala',
    subtitle: 'Detecta la tonalidad y canta dentro de ella',
    icon: Icons.piano_rounded,
    color: AppColors.sky,
    route: Routes.scale,
  );
  static const harmony = AppFeature(
    title: 'Primera y segunda voz',
    subtitle: 'Te guía en vivo para hacer la armonía',
    icon: Icons.queue_music_rounded,
    color: AppColors.pink,
    route: Routes.harmony,
  );
  static const voiceTest = AppFeature(
    title: 'Test de tipo de voz',
    subtitle: 'Descubre tu rango y tu tesitura',
    icon: Icons.record_voice_over_rounded,
    color: AppColors.amber,
    route: Routes.voiceTest,
  );
  static const songFit = AppFeature(
    title: '¿Me queda esta canción?',
    subtitle: 'Compara la canción con tu rango',
    icon: Icons.library_music_rounded,
    color: AppColors.mint,
    route: Routes.songFit,
  );
  static const warmup = AppFeature(
    title: 'Calentamiento diario',
    subtitle: '10 minutos al día y mantén tu racha',
    icon: Icons.local_fire_department_rounded,
    color: Color(0xFFFF8A4C),
    route: Routes.warmup,
  );

  static const all = [tuner, scale, harmony, voiceTest, songFit, warmup];
  static const practice = [scale, harmony, warmup];
  static const myVoice = [voiceTest, songFit];
}
