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

  static ButtonStyle small() {
    return const ButtonStyle(
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500
      )),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16)),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(32))
    );
  }

  static ButtonStyle medium() {
    return const ButtonStyle(
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500
      )),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 24)),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(40))
    );
  }

  static ButtonStyle large() {
    return const ButtonStyle(
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500
      )),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 28)),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(48))
    );
  }

  static ButtonStyle xlarge() {
    return const ButtonStyle(
      textStyle: WidgetStatePropertyAll(TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500
      )),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 32)),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(56))
    );
  }

}