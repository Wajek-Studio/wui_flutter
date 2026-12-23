import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';
import 'package:wui_flutter/buttons/button_sizes.dart';

class WuiOutlinedButton extends StatelessWidget {

  final WuiButtonSize size;
  final WuiButtonColor color;
  final Widget? child;
  final void Function()? onPressed;

  const WuiOutlinedButton({
    super.key, 
    this.color = WuiButtonColor.normal,
    this.size = WuiButtonSize.small,
    this.child, 
    this.onPressed
  });

  static ButtonStyle getColorStyle(BuildContext context, WuiButtonColor color) {
    switch(color) {
      case WuiButtonColor.error: return ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(
          color: Theme.of(context).colorScheme.error
        )),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.error.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.error.withAlpha(20);
        }),
        foregroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.error)
      );
      case WuiButtonColor.primary: return ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(
          color: Theme.of(context).colorScheme.primary
        )),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.primary.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.primary.withAlpha(20);
        }),
        foregroundColor: WidgetStatePropertyAll(Theme.of(context).colorScheme.primary)
      );
      default: return ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(
          color: Theme.of(context).colorScheme.outline
        )),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if(states.contains(WidgetState.pressed)) {
            return Theme.of(context).colorScheme.onSurface.withAlpha(25);  
          }
          return Theme.of(context).colorScheme.onSurface.withAlpha(20);
        }),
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
    return OutlinedButton(
      style: _getStyle(context),
      onPressed: onPressed, 
      child: child
    );
  }
}