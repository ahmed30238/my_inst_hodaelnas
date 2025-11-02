import 'package:flutter/material.dart';

class MainColors {
  // User Customizable Colors (5 colors maximum)
  static Color _userPrimary = const Color(0xFF84A63D);
  static Color _userSecondary = const Color(0xFF305157);
  static Color _userAccent = const Color(0xFFA4C94F);
  static Color _userBackground = const Color(0xFFFAFCF8);
  static Color _userSurface = const Color(0xFFFFFFFF);

  // Method to update user colors
  static void updateUserColors({
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? surface,
  }) {
    if (primary != null) _userPrimary = primary;
    if (secondary != null) _userSecondary = secondary;
    if (accent != null) _userAccent = accent;
    if (background != null) _userBackground = background;
    if (surface != null) _userSurface = surface;
  }

  // Primary Brand Colors (matching exact values)
  static Color get primary => _userPrimary;
  static Color get primaryLight => _userPrimary == const Color(0xFF84A63D)
      ? const Color(0xFFEDFAF5)
      : _lighten(_userPrimary, 0.4);

  static Color get secondary => _userSecondary;
  static Color get secondaryDark => _userSecondary == const Color(0xFF305157)
      ? const Color(0xFF192A2B)
      : _darken(_userSecondary, 0.2);

  // Border and Input Colors (matching exact values)
  static Color get borderPrimary => _userPrimary == const Color(0xFF84A63D)
      ? const Color(0xFFE8F1E4)
      : _lighten(_userPrimary, 0.35);

  static Color get accent => _userAccent;

  // System Colors (Fixed - Not customizable)
  static const warning = Color(0xFFFFD130);
  static const error = Color(0xFFB91C1C);
  static const success = Color(0xFF17B889);
  static const onError = Color(0xFFFFF0F0);
  static const onSuccess = Color(0xFFE8F8F3);

  // Utility Colors (matching exact values)
  static const transparent = Colors.transparent;

  static Color get surface => _userBackground;

  static Color get onSurface => _userSecondary == const Color(0xFF305157)
      ? const Color(0xFF192A2B)
      : _darken(_userSecondary, 0.1);

  static Color get surfaceVariant => _userBackground == const Color(0xFFFAFCF8)
      ? const Color(0xFFF7F9F6)
      : _lighten(_userBackground, 0.02);

  static Color get inputFill => _userBackground == const Color(0xFFFAFCF8)
      ? const Color(0xFFF4F7F2)
      : _lighten(_userBackground, 0.05);

  static Color get outline => _userPrimary == const Color(0xFF84A63D)
      ? const Color(0xFFE8F1E4)
      : _lighten(_userPrimary, 0.35);

  static Color get onSurfaceVariant =>
      (_userSecondary == const Color(0xFF305157) &&
          _userPrimary == const Color(0xFF84A63D))
      ? const Color(0xFF5A6B5C)
      : _adjustSaturation(_darken(_userSecondary, 0.05), -0.1);

  static Color get surfaceContainerHighest =>
      _userBackground == const Color(0xFFFAFCF8)
      ? const Color(0xFFF7F9F6)
      : _lighten(_userBackground, 0.02);

  static Color get outlineVariant => _userPrimary == const Color(0xFF84A63D)
      ? const Color(0xFFE8F1E4)
      : _lighten(_userPrimary, 0.35);

  // Text and contrast colors (matching exact values)
  static Color get muted =>
      (_userSecondary == const Color(0xFF305157) &&
          _userPrimary == const Color(0xFF84A63D))
      ? const Color(0xFF5A6B5C)
      : _adjustSaturation(_darken(_userSecondary, 0.05), -0.1);

  static Color get onSurfaceSecondary =>
      (_userSecondary == const Color(0xFF305157) &&
          _userPrimary == const Color(0xFF84A63D))
      ? const Color(0xFF5A6B5C)
      : _adjustSaturation(_darken(_userSecondary, 0.05), -0.1);

  static Color get onPrimary => _userPrimary == const Color(0xFF84A63D)
      ? const Color(0xFF000000)
      : _getContrastColor(_userPrimary);

  static Color get onSecondary => _userSecondary == const Color(0xFF305157)
      ? const Color(0xFF192A2B)
      : _getContrastColor(_userSecondary);

  static Color get background => _userBackground;
  static Color get surface2 => _userSurface;

  // Tertiary color (matching exact values)
  static Color get tertiary =>
      (_userAccent == const Color(0xFFA4C94F) &&
          _userPrimary == const Color(0xFF84A63D))
      ? const Color(0xFFE08420)
      : _adjustSaturation(_userAccent, 0.2);

  static Color get onTertiary => tertiary == const Color(0xFFE08420)
      ? const Color(0xFFFFFCF0)
      : _getContrastColor(tertiary);

  static Color get gradient => _userPrimary;

  // Helper methods to generate colors from user colors
  static Color _lighten(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness + amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color _darken(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  static Color _adjustSaturation(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withSaturation((hsl.saturation + amount).clamp(0.0, 1.0))
        .toColor();
  }

  // Helper to determine if white or black text should be used
  static Color _getContrastColor(Color color) {
    // Calculate relative luminance
    double luminance = color.computeLuminance();
    return luminance < 0.5 ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
  }

  // Method to reset to default colors
  static void resetToDefaults() {
    _userPrimary = const Color(0xFF84A63D);
    _userSecondary = const Color(0xFF305157);
    _userAccent = const Color(0xFFA4C94F);
    _userBackground = const Color(0xFFFAFCF8);
    _userSurface = const Color(0xFFFFFFFF);
  }

  // Method to get current user colors (for saving/loading)
  static Map<String, Color> getUserColors() {
    return {
      'primary': _userPrimary,
      'secondary': _userSecondary,
      'accent': _userAccent,
      'background': _userBackground,
      'surface': _userSurface,
    };
  }

  // Method to set all user colors at once
  static void setUserColors(Map<String, Color> colors) {
    _userPrimary = colors['primary'] ?? _userPrimary;
    _userSecondary = colors['secondary'] ?? _userSecondary;
    _userAccent = colors['accent'] ?? _userAccent;
    _userBackground = colors['background'] ?? _userBackground;
    _userSurface = colors['surface'] ?? _userSurface;
  }
}
