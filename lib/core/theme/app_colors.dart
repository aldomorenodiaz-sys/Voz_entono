import 'package:material_ui/material_ui.dart';

/// Paleta de marca de Voz en Tono.
abstract final class AppColors {
  // Marca
  static const violet = Color(0xFF6D4AFF);
  static const violetLight = Color(0xFF9B85FF);
  static const pink = Color(0xFFFF4D8D);
  static const mint = Color(0xFF3CF0B0); // afinado
  static const amber = Color(0xFFFFB547); // cerca
  static const coral = Color(0xFFFF5A5F); // desafinado
  static const sky = Color(0xFF4CC9F0);

  // Superficies modo oscuro
  static const ink = Color(0xFF0B0A1A);
  static const night = Color(0xFF131128);
  static const nightHigh = Color(0xFF1C1938);
  static const nightHighest = Color(0xFF26224A);

  // Superficies modo claro
  static const paper = Color(0xFFF7F6FC);
  static const cloud = Color(0xFFFFFFFF);
  static const mist = Color(0xFFEDEBF7);

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [violet, pink],
  );

  static const nightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A1440), ink],
  );
}
