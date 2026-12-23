import 'package:flutter/material.dart';

class WuiTypography {

  

  static get displayLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 57,
    height: 64,
    letterSpacing: -0.25
  );

  static get displayMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 45,
    height: 52,
    letterSpacing: 0
  );

  static get displaySmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 36,
    height: 44,
    letterSpacing: 0
  );

  static get headlineLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 32,
    height: 40,
    letterSpacing: 0
  );

  static get headlineMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 28,
    height: 36,
    letterSpacing: 0
  );

  static get headlineSmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 24,
    height: 32,
    letterSpacing: 0
  );

  static get bodyLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 16,
    height: 24,
    letterSpacing: 0.5
  );

  static get bodyMedium => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.25
  );

  static get bodySmall => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 12,
    height: 16,
    letterSpacing: 0.4
  );

  static get labelLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.1
  );

  static get labelMedium => const TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 12,
    height: 16,
    letterSpacing: 0.5
  );

  static get labelSmall => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 11,
    height: 16,
    letterSpacing: 0.5
  );

  static get titleLarge => const TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 22,
    height: 28,
    letterSpacing: 0
  );

  static get titleMedium => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24,
    letterSpacing: 0.15
  );

  static get titleSmall => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.1
  );

  static get displayLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 57,
    height: 64,
    letterSpacing: -0.25
  );

  static get displayMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 45,
    height: 52,
    letterSpacing: 0
  );

  static get displaySmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 36,
    height: 44,
    letterSpacing: 0
  );

  static get headingLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 32,
    height: 40,
    letterSpacing: 0
  );

  static get headingMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 28,
    height: 36,
    letterSpacing: 0
  );

  static get headingSmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 24,
    height: 32,
    letterSpacing: 0
  );

  static get bodyLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24,
    letterSpacing: 0.5
  );

  static get bodyMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.25
  );

  static get bodySmallEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 16,
    letterSpacing: 0.4
  );

  static get labelLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.1
  );

  static get labelMediumEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 12,
    height: 16,
    letterSpacing: 0.5
  );

  static get labelSmallEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 11,
    height: 16,
    letterSpacing: 0.5
  );

  static get titleLargeEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 22,
    height: 28,
    letterSpacing: 0
  );

  static get titleMediumEm => const TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 24,
    letterSpacing: 0.15
  );

  static get titleSmallEm => const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 14,
    height: 20,
    letterSpacing: 0.1
  );

  static get defaultTextStyle => const TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400
  );

  static get drawerHeaderTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w400,
    fontSize: 16.0,
    height: 1.5
  );

  static get drawerHeaderSubTitleStyle => defaultTextStyle.copyWith(
    height: 1.5
  );

  static get drawerDividerTextStyle => defaultTextStyle.copyWith(
    color: Colors.black54,
    fontWeight: FontWeight.w700,
    fontSize: 12.0
  );

  static get drawerButtonTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500
  );

  static get sliverTitleTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.normal,
    fontSize: 32.0
  );

  static get sliverSubTitleTextStyle => defaultTextStyle;

  static get listTileTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 16.0,
    height: 1.15
  );

  static get listTileSubTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.normal,
    height: 1.375
  );

  static get sheetTitleStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 18.0,
    height: 1.5
  );

  static get buttonTextStyle => defaultTextStyle.copyWith(
    fontWeight: FontWeight.w500
  );

}

