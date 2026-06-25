import 'package:flutter/material.dart';

/// AppColors defines the standard design color tokens for the Vedic app.
class AppColors {
  AppColors._();

  // Primary Brand Colors
  static const Color primary = Color(0xFF5D13B3); // Deep Royal Purple
  static const Color primaryLight = Color(0xFF8F3DFF);
  static const Color primaryDark = Color(0xFF320078);

  // Secondary / Accents
  static const Color accentGold = Color(0xFFFFB300); // Sacred Gold
  static const Color accentAmber = Color(0xFFFF9100);

  // Status Colors
  static const Color success = Color(0xFF1B5E20); // Success Green
  static const Color successLight = Color(0xFF4CAF50);
  static const Color error = Color(0xFFB71C1C); // Error Red
  static const Color errorLight = Color(0xFFE53935);
  static const Color pending = Color(0xFFE65100); // Pending Amber/Orange
  static const Color pendingLight = Color(0xFFFF9800);
  static const Color confirmed = Color(0xFF0D47A1); // Confirmed Blue
  static const Color confirmedLight = Color(0xFF2196F3);

  // Backgrounds - Light Mode
  static const Color bgLight = Color(0xFFF5F4FA);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textLightPrimary = Color(0xFF110C24);
  static const Color textLightSecondary = Color(0xFF6B667A);
  static const Color dividerLight = Color(0xFFE5E2EC);

  // Backgrounds - Dark Mode
  static const Color bgDark = Color(0xFF0F0B1E);
  static const Color cardDark = Color(0xFF1B162E);
  static const Color textDarkPrimary = Color(0xFFF5F4FA);
  static const Color textDarkSecondary = Color(0xFFA09CAD);
  static const Color dividerDark = Color(0xFF2A243F);

  // Custom Gradients
  static const List<Color> splashGradient = [
    Color(0xFF5D13B3),
    Color(0xFF280654),
  ];

  static const List<Color> goldGradient = [
    Color(0xFFFFA000),
    Color(0xFFFFD54F),
  ];

  static const List<Color> purpleGradient = [
    Color(0xFF5D13B3),
    Color(0xFF8F3DFF),
  ];

  static const List<Color> accentRedGradient = [
    Color(0xFFE53935),
    Color(0xFFB71C1C),
  ];

  static const List<Color> accentGreenGradient = [
    Color(0xFF4CAF50),
    Color(0xFF1B5E20),
  ];

  // Neutral Colors (Direct Colors alternatives)
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);

  // Specific Opacities / Shades
  static const Color black12 = Color(0x1F000000);
  static const Color black26 = Color(0x42000000);
  static const Color black87 = Color(0xDD000000);

  static const Color white24 = Color(0x3DFFFFFF);
  static const Color white38 = Color(0x62FFFFFF);
  static const Color white60 = Color(0x99FFFFFF);
  static const Color white70 = Color(0xB3FFFFFF);

  // Amber and Orange shades for Muhurtha / Earnings
  static const Color amber900 = Color(0xFFFF6F00);
  static const Color amber950 = Color(
    0xFF3E2723,
  ); // A dark brownish-amber shade
  static const Color green200 = Color(0xFFA5D6A7);
  static const Color green300 = Color(0xFF81C784);
  static const Color orange200 = Color(0xFFFFCC80);

  // Feature specific gradients
  static const List<Color> totalBookingsGradient = [
    Color(0xFF2196F3),
    Color(0xFF0D47A1),
  ];
  static const List<Color> pendingBookingsGradient = [
    Color(0xFFFF9800),
    Color(0xFFE65100),
  ];
  static const List<Color> completedBookingsGradient = [
    Color(0xFF4CAF50),
    Color(0xFF1B5E20),
  ];
  static const List<Color> totalEarningsGradient = [
    Color(0xFF9C27B0),
    Color(0xFF4A148C),
  ];
}
