// lib/theme.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6B4423);        // Marron foncé (boutons, accents)
  static const Color secondary = Color(0xFF8B6D47);      // Marron taupe (textes secondaires)
  static const Color accent = Color(0xFF4A7C8E);         // Bleu-gris (détails, icônes)
  static const Color green = Color(0xFF008F39);
  static const Color background = Color(0xFFF8F6F3);     // Gris très clair (fond)
  static const Color textDark = Color(0xFF3D2817);       // Marron très foncé (texte principal)
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}

class AppStyles {
  static const TextStyle titleLarge = TextStyle(
    fontSize: 28.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 16.0,
    color: AppColors.textDark,
    height: 1.5,
  );

  static final ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.white,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}