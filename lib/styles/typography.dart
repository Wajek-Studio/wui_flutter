import 'package:flutter/material.dart';

class WuiTypography {
  static TextStyle get displayLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 57,
    height: 64 / 57,
    letterSpacing: -0.25,
  );

  static TextStyle get displayMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 45,
    height: 52 / 45,
    letterSpacing: 0,
  );

  static TextStyle get displaySmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 36,
    height: 44 / 36,
    letterSpacing: 0,
  );

  static TextStyle get headlineLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 32,
    height: 40 / 32,
    letterSpacing: 0,
  );

  static TextStyle get headlineMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 28,
    height: 36 / 28,
    letterSpacing: 0,
  );

  static TextStyle get headlineSmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 24,
    height: 32 / 24,
    letterSpacing: 0,
  );

  static TextStyle get bodyLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0.5,
  );

  static TextStyle get bodyMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.25,
  );

  static TextStyle get bodySmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.4,
  );

  static TextStyle get labelLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle get labelMedium => const TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.5,
  );

  static TextStyle get labelSmall => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 11,
    height: 16 / 11,
    letterSpacing: 0.5,
  );

  static TextStyle get titleLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: 0,
  );

  static TextStyle get titleMedium => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0.15,
  );

  static TextStyle get titleSmall => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle get displayLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 57,
    height: 64 / 57,
    letterSpacing: -0.25,
  );

  static TextStyle get displayMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 45,
    height: 52 / 45,
    letterSpacing: 0,
  );

  static TextStyle get displaySmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 36,
    height: 44 / 36,
    letterSpacing: 0,
  );

  static TextStyle get headingLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 32,
    height: 40 / 32,
    letterSpacing: 0,
  );

  static TextStyle get headingMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 28,
    height: 36 / 28,
    letterSpacing: 0,
  );

  static TextStyle get headingSmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 24,
    height: 32 / 24,
    letterSpacing: 0,
  );

  static TextStyle get bodyLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0.5,
  );

  static TextStyle get bodyMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.25,
  );

  static TextStyle get bodySmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.4,
  );

  static TextStyle get labelLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle get labelMediumEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0.5,
  );

  static TextStyle get labelSmallEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 11,
    height: 16 / 11,
    letterSpacing: 0.5,
  );

  static TextStyle get titleLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: 0,
  );

  static TextStyle get titleMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0.15,
  );

  static TextStyle get titleSmallEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static TextStyle get defaultTextStyle => const TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
  );

  static TextStyle get drawerHeaderTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w400,
    fontSize: 16.0,
    height: 1.5,
  );

  static TextStyle get drawerHeaderSubTitleStyle => defaultTextStyle.copyWith(
    height: 1.5,
  );

  static TextStyle get drawerDividerTextStyle => defaultTextStyle.copyWith(
    color: Colors.black54,
    fontWeight: FontWeight.w700,
    fontSize: 12.0,
  );

  static TextStyle get drawerButtonTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500,
  );

  static TextStyle get sliverTitleTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.normal,
    fontSize: 32.0,
  );

  static TextStyle get sliverSubTitleTextStyle => defaultTextStyle;

  static TextStyle get listTileOverlineStyle => bodyMedium;

  static TextStyle get listTileTitleStyle => bodyLarge;

  static TextStyle get listTileSubTitleStyle => bodyMedium;

  static TextStyle get listTileTrailingStyle => labelSmall;

  static TextStyle get sheetTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 18.0,
    height: 1.5,
  );

  static TextStyle get buttonTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500,
  );
}
