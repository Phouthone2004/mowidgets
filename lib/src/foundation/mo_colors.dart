import 'package:flutter/material.dart';

class MoColors {
  // Background & Cards
  static const Color background = Color(0xFF101010);
  static const Color card = Color(0xFF1C1C1E);
  static const Color cardLighter = Color(0xFF28282A);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF8E8E93);

  // Accents
  static const Color green = Color(0xFF00C48C);
  static const Color greenBackground = Color(0xFF103328);
  static const Color iconBackground = Color(0xFF28282A);
  static const Color white = Colors.white;

  // Gradients
  static const LinearGradient pinkGradient = LinearGradient(
    colors: [Color(0xFFFF4B72), Color(0xFFFF725B)],
  );
  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF4285F4), Color(0xFF5C94FF)],
  );
  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF8C52FF), Color(0xFFA57CFF)],
  );
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFFF914D), Color(0xFFFFB182)],
  );

  // Borders
  static Border subtleBorder = Border.all(
    color: Colors.white.withValues(alpha: 0.08),
    width: 1,
  );
}
