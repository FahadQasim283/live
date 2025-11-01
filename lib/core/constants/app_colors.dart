import 'package:flutter/material.dart' show Color;

/// App color scheme based on the "Live" app icon
/// Main colors: Deep Navy Blue, Electric Blue, Cyan, Pink/Magenta
class AppColors {
  AppColors._();

  // Primary Colors - Blues and Purples from the icon
  static const Color primaryDarkBlue = Color(0xFF0A0E27); // Deep navy background
  static const Color primaryBlue = Color(0xFF1E3A8A); // Dark blue
  static const Color electricBlue = Color(0xFF3B82F6); // Bright blue from "live" text
  static const Color royalBlue = Color(0xFF2563EB); // Medium blue

  // Accent Colors - Cyans and Light Blues
  static const Color cyan = Color(0xFF06B6D4); // Cyan accent
  static const Color lightCyan = Color(0xFF22D3EE); // Light cyan
  static const Color skyBlue = Color(0xFF38BDF8); // Sky blue

  // Secondary Colors - Pinks and Magentas from hearts
  static const Color pink = Color(0xFFEC4899); // Pink hearts
  static const Color hotPink = Color(0xFFDB2777); // Hot pink
  static const Color magenta = Color(0xFFD946EF); // Magenta
  static const Color lightPink = Color(0xFFF9A8D4); // Light pink

  // Gradient Colors
  static const Color gradientStart = Color(0xFF1E1B4B); // Deep purple-blue
  static const Color gradientMiddle = Color(0xFF312E81); // Purple
  static const Color gradientEnd = Color(0xFF4F46E5); // Indigo

  // Neutral Colors
  static const Color background = Color(0xFF0F172A); // Dark background
  static const Color surface = Color(0xFF1E293B); // Card/surface color
  static const Color surfaceLight = Color(0xFF334155); // Lighter surface

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF); // White text
  static const Color textSecondary = Color(0xFFCBD5E1); // Light gray
  static const Color textTertiary = Color(0xFF94A3B8); // Medium gray
  static const Color textDisabled = Color(0xFF64748B); // Disabled text

  // Functional Colors
  static const Color success = Color(0xFF10B981); // Green
  static const Color warning = Color(0xFFF59E0B); // Orange
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = cyan; // Use cyan for info

  // Special Effects
  static const Color glow = Color(0xFF818CF8); // Glow effect color
  static const Color shimmer = Color(0xFF60A5FA); // Shimmer effect

  // Border and Divider
  static const Color border = Color(0xFF334155); // Border color
  static const Color divider = Color(0xFF1E293B); // Divider color

  // Overlay and Shadow
  static const Color overlay = Color(0x80000000); // 50% black overlay
  static const Color shadowColor = Color(0x40000000); // 25% black shadow

  // Input Fields
  static const Color inputBackground = Color(0xFF1E293B);
  static const Color inputBorder = Color(0xFF475569);
  static const Color inputFocused = electricBlue;

  // Button Colors
  static const Color buttonPrimary = electricBlue;
  static const Color buttonSecondary = cyan;
  static const Color buttonDisabled = Color(0xFF475569);
  static const Color buttonDanger = error;

  // Utility getters for gradients
  static List<Color> get primaryGradient => [gradientStart, gradientMiddle, gradientEnd];

  static List<Color> get blueGradient => [primaryBlue, electricBlue, skyBlue];

  static List<Color> get cyanGradient => [cyan, lightCyan, skyBlue];

  static List<Color> get pinkGradient => [hotPink, pink, lightPink];
}
