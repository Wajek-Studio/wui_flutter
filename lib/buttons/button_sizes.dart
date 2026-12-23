import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';

class WuiButtonSizes {

  static ButtonStyle get(WuiButtonSize size) {
    switch(size) {
      case WuiButtonSize.xlarge: return xlarge();
      case WuiButtonSize.large: return large();
      case WuiButtonSize.medium: return medium();
      default: return small();
    }
  }

  static ButtonStyle getIcon(WuiButtonSize size) {
    return get(size).copyWith(
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      fixedSize: WidgetStatePropertyAll(Size.square(_dimension(size))),
      iconSize: WidgetStatePropertyAll(_iconSize(size))
    );
  }

  static double _dimension(WuiButtonSize size) {
    switch(size) {
      case WuiButtonSize.xlarge: return 56;
      case WuiButtonSize.large: return 48;
      case WuiButtonSize.medium: return 40;
      default: return 32;
    }
  }

  static double _iconSize(WuiButtonSize size) {
    switch(size) {
      case WuiButtonSize.xlarge: return 32;
      case WuiButtonSize.large: return 28;
      case WuiButtonSize.medium: return 24;
      default: return 20;
    }
  }

  static ButtonStyle _style({
    required double height,
    required double horizontalPadding,
    required double fontSize
  }) {
    return ButtonStyle(
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w600
      )),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: horizontalPadding)
      ),
      minimumSize: const WidgetStatePropertyAll(Size.zero),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(height)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap
    );
  }

  static ButtonStyle small() {
    return _style(height: 32, horizontalPadding: 16, fontSize: 12);
  }

  static ButtonStyle medium() {
    return _style(height: 40, horizontalPadding: 24, fontSize: 14);
  }

  static ButtonStyle large() {
    return _style(height: 48, horizontalPadding: 28, fontSize: 14);
  }

  static ButtonStyle xlarge() {
    return _style(height: 56, horizontalPadding: 32, fontSize: 16);
  }

}