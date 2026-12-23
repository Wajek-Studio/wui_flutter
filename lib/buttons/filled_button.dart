import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';
import 'package:wui_flutter/buttons/button_sizes.dart';

class WuiFilledButton extends StatelessWidget {

  final WuiButtonSize size;
  final WuiButtonColor color;
  final Widget? child;
  final void Function()? onPressed;

  const WuiFilledButton({super.key, 
    this.color = WuiButtonColor.normal,
    this.size = WuiButtonSize.small,
    this.child,
    this.onPressed
  });

  static ButtonStyle getColorStyle(BuildContext context, WuiButtonColor color) {
    switch(color) {
      case WuiButtonColor.error: return ButtonStyle(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.onError.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.onError.withAlpha(20);
        }),
        backgroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.error),
        foregroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.onError)
      );
      case WuiButtonColor.primary: return ButtonStyle(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.onPrimary.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.onPrimary.withAlpha(20);
        }),
        backgroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.primary),
        foregroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.onPrimary)
      );
      default: return ButtonStyle(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.onSurface.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.onSurface.withAlpha(20);
        }),
        backgroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.surfaceContainer),
        foregroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.onSurface)
      );
    }
  }

  ButtonStyle _getStyle(BuildContext context) {
    var style = WuiButtonSizes.get(size);
    style = style.merge(getColorStyle(context, color));
    return style;
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: _getStyle(context),
      onPressed: onPressed,
      child: child,
    );
  }
}