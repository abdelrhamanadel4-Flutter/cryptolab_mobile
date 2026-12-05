import 'package:flutter/material.dart';

class AppColorsLight {
  AppColorsLight._();

  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryDark = Color(0xFF4338CA);
  static const Color primarySoft = Color(0xFFEEF2FF);
  static const Color accent = Color(0xFF06B6D4);
  static const Color accentSoft = Color(0xFFCFFAFE);

  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF1F5F9);

  static const Color textPrimary = Color(0xFF0B1220);
  static const Color textSecondary = Color(0xFF5B6B82);
  static const Color textMuted = Color(0xFF8A99AD);

  static const Color border = Color(0xFFE4E9F2);
  static const Color borderSubtle = Color(0xFFF1F5F9);

  static const Color success = Color(0xFF10B981);
  static const Color successSoft = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerSoft = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoSoft = Color(0xFFDBEAFE);

  static const Color codeBackground = Color(0xFF0F172A);
  static const Color codeText = Color(0xFFA5F3FC);

  static const Color shadow = Color(0x140B1220);
}

class AppColorsDark {
  AppColorsDark._();

  static const Color primary = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF6366F1);
  static const Color primarySoft = Color(0xFF1E1B4B);
  static const Color accent = Color(0xFF22D3EE);
  static const Color accentSoft = Color(0xFF164E63);

  static const Color background = Color(0xFF070B14);
  static const Color surface = Color(0xFF0F172A);
  static const Color surfaceAlt = Color(0xFF1E293B);

  static const Color textPrimary = Color(0xFFE6EDF7);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  static const Color border = Color(0xFF1E293B);
  static const Color borderSubtle = Color(0xFF162033);

  static const Color success = Color(0xFF34D399);
  static const Color successSoft = Color(0xFF064E3B);
  static const Color warning = Color(0xFFFBBF24);
  static const Color warningSoft = Color(0xFF78350F);
  static const Color danger = Color(0xFFF87171);
  static const Color dangerSoft = Color(0xFF7F1D1D);
  static const Color info = Color(0xFF60A5FA);
  static const Color infoSoft = Color(0xFF1E3A8A);

  static const Color codeBackground = Color(0xFF020617);
  static const Color codeText = Color(0xFFA5F3FC);

  static const Color shadow = Color(0x66000000);
}

/// Convenience accessors so widgets stay short and theme-aware.
extension AppThemeColors on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get primaryColor =>
      isDarkMode ? AppColorsDark.primary : AppColorsLight.primary;
  Color get primaryDarkColor =>
      isDarkMode ? AppColorsDark.primaryDark : AppColorsLight.primaryDark;
  Color get primarySoftColor =>
      isDarkMode ? AppColorsDark.primarySoft : AppColorsLight.primarySoft;
  Color get accentColor =>
      isDarkMode ? AppColorsDark.accent : AppColorsLight.accent;
  Color get backgroundColor =>
      isDarkMode ? AppColorsDark.background : AppColorsLight.background;
  Color get surfaceColor =>
      isDarkMode ? AppColorsDark.surface : AppColorsLight.surface;
  Color get surfaceAltColor =>
      isDarkMode ? AppColorsDark.surfaceAlt : AppColorsLight.surfaceAlt;
  Color get textPrimary =>
      isDarkMode ? AppColorsDark.textPrimary : AppColorsLight.textPrimary;
  Color get textSecondary =>
      isDarkMode ? AppColorsDark.textSecondary : AppColorsLight.textSecondary;
  Color get textMuted =>
      isDarkMode ? AppColorsDark.textMuted : AppColorsLight.textMuted;
  Color get borderColor =>
      isDarkMode ? AppColorsDark.border : AppColorsLight.border;
  Color get successColor =>
      isDarkMode ? AppColorsDark.success : AppColorsLight.success;
  Color get successSoft =>
      isDarkMode ? AppColorsDark.successSoft : AppColorsLight.successSoft;
  Color get warningColor =>
      isDarkMode ? AppColorsDark.warning : AppColorsLight.warning;
  Color get warningSoft =>
      isDarkMode ? AppColorsDark.warningSoft : AppColorsLight.warningSoft;
  Color get dangerColor =>
      isDarkMode ? AppColorsDark.danger : AppColorsLight.danger;
  Color get dangerSoft =>
      isDarkMode ? AppColorsDark.dangerSoft : AppColorsLight.dangerSoft;
  Color get infoColor =>
      isDarkMode ? AppColorsDark.info : AppColorsLight.info;
  Color get infoSoft =>
      isDarkMode ? AppColorsDark.infoSoft : AppColorsLight.infoSoft;
  Color get codeBackground =>
      isDarkMode ? AppColorsDark.codeBackground : AppColorsLight.codeBackground;
  Color get codeText =>
      isDarkMode ? AppColorsDark.codeText : AppColorsLight.codeText;
  Color get shadowColor =>
      isDarkMode ? AppColorsDark.shadow : AppColorsLight.shadow;
}
