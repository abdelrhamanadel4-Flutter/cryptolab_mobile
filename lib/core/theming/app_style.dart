import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppStyles {
  AppStyles._();

  static TextStyle _jakarta(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? letterSpacing,
  }) => GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );

  static TextStyle _syne(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
  }) => GoogleFonts.syne(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );

  // ------------------------------ Light ------------------------------
  static final TextStyle font11RegularLight =
      _jakarta(11, FontWeight.w400, AppColorsLight.textMuted);
  static final TextStyle font12RegularLight =
      _jakarta(12, FontWeight.w400, AppColorsLight.textSecondary);
  static final TextStyle font12MediumLight =
      _jakarta(12, FontWeight.w500, AppColorsLight.textSecondary);
  static final TextStyle font13RegularLight =
      _jakarta(13, FontWeight.w400, AppColorsLight.textSecondary);
  static final TextStyle font13MediumLight =
      _jakarta(13, FontWeight.w500, AppColorsLight.textPrimary);
  static final TextStyle font14RegularLight =
      _jakarta(14, FontWeight.w400, AppColorsLight.textSecondary);
  static final TextStyle font14MediumLight =
      _jakarta(14, FontWeight.w500, AppColorsLight.textPrimary);
  static final TextStyle font14BoldLight =
      _jakarta(14, FontWeight.w700, AppColorsLight.textPrimary);
  static final TextStyle font15MediumLight =
      _jakarta(15, FontWeight.w500, AppColorsLight.textPrimary);
  static final TextStyle font16MediumLight =
      _jakarta(16, FontWeight.w500, AppColorsLight.textPrimary);
  static final TextStyle font16BoldLight =
      _jakarta(16, FontWeight.w700, AppColorsLight.textPrimary);
  static final TextStyle font18BoldLight =
      _jakarta(18, FontWeight.w700, AppColorsLight.textPrimary);
  static final TextStyle font20BoldLight =
      _jakarta(20, FontWeight.w700, AppColorsLight.textPrimary);
  static final TextStyle font22BoldLight =
      _jakarta(22, FontWeight.w800, AppColorsLight.textPrimary);
  static final TextStyle font24BoldLight =
      _jakarta(24, FontWeight.w800, AppColorsLight.textPrimary, height: 1.2);
  static final TextStyle font28ExtraLight =
      _jakarta(28, FontWeight.w800, AppColorsLight.textPrimary, height: 1.15);
  static final TextStyle font32ExtraLight =
      _jakarta(32, FontWeight.w800, AppColorsLight.textPrimary, height: 1.1);
  static final TextStyle display24Light =
      _syne(24, FontWeight.w800, AppColorsLight.textPrimary, height: 1.15);
  static final TextStyle display28Light =
      _syne(28, FontWeight.w800, AppColorsLight.textPrimary, height: 1.1);
  static final TextStyle display34Light =
      _syne(34, FontWeight.w800, AppColorsLight.textPrimary, height: 1.05);

  // ------------------------------ Dark -------------------------------
  static final TextStyle font11RegularDark =
      _jakarta(11, FontWeight.w400, AppColorsDark.textMuted);
  static final TextStyle font12RegularDark =
      _jakarta(12, FontWeight.w400, AppColorsDark.textSecondary);
  static final TextStyle font12MediumDark =
      _jakarta(12, FontWeight.w500, AppColorsDark.textSecondary);
  static final TextStyle font13RegularDark =
      _jakarta(13, FontWeight.w400, AppColorsDark.textSecondary);
  static final TextStyle font13MediumDark =
      _jakarta(13, FontWeight.w500, AppColorsDark.textPrimary);
  static final TextStyle font14RegularDark =
      _jakarta(14, FontWeight.w400, AppColorsDark.textSecondary);
  static final TextStyle font14MediumDark =
      _jakarta(14, FontWeight.w500, AppColorsDark.textPrimary);
  static final TextStyle font14BoldDark =
      _jakarta(14, FontWeight.w700, AppColorsDark.textPrimary);
  static final TextStyle font15MediumDark =
      _jakarta(15, FontWeight.w500, AppColorsDark.textPrimary);
  static final TextStyle font16MediumDark =
      _jakarta(16, FontWeight.w500, AppColorsDark.textPrimary);
  static final TextStyle font16BoldDark =
      _jakarta(16, FontWeight.w700, AppColorsDark.textPrimary);
  static final TextStyle font18BoldDark =
      _jakarta(18, FontWeight.w700, AppColorsDark.textPrimary);
  static final TextStyle font20BoldDark =
      _jakarta(20, FontWeight.w700, AppColorsDark.textPrimary);
  static final TextStyle font22BoldDark =
      _jakarta(22, FontWeight.w800, AppColorsDark.textPrimary);
  static final TextStyle font24BoldDark =
      _jakarta(24, FontWeight.w800, AppColorsDark.textPrimary, height: 1.2);
  static final TextStyle font28ExtraDark =
      _jakarta(28, FontWeight.w800, AppColorsDark.textPrimary, height: 1.15);
  static final TextStyle font32ExtraDark =
      _jakarta(32, FontWeight.w800, AppColorsDark.textPrimary, height: 1.1);
  static final TextStyle display24Dark =
      _syne(24, FontWeight.w800, AppColorsDark.textPrimary, height: 1.15);
  static final TextStyle display28Dark =
      _syne(28, FontWeight.w800, AppColorsDark.textPrimary, height: 1.1);
  static final TextStyle display34Dark =
      _syne(34, FontWeight.w800, AppColorsDark.textPrimary, height: 1.05);

  // Monospace style used for hashes, keys and ciphertext.
  static TextStyle mono(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w500,
  }) => TextStyle(
    fontFamily: 'monospace',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: 1.4,
    letterSpacing: 0.4,
  );
}
