import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';
import 'package:wui_flutter/buttons/button_sizes.dart';
import 'package:wui_flutter/buttons/outlined_button.dart';

class WuiOutlinedIconButton extends StatelessWidget {

  final WuiButtonSize size;
  final WuiButtonColor color;
  final Widget icon;
  final void Function()? onPressed;

  const WuiOutlinedIconButton({super.key,
    this.color = WuiButtonColor.normal,
    this.size = WuiButtonSize.small,
    required this.icon,
    this.onPressed
  });

  ButtonStyle _getStyle(BuildContext context) {
    var style = WuiButtonSizes.getIcon(size);
    style = style.merge(WuiOutlinedButton.getColorStyle(context, color));
    return style;
  }

  @override
  Widget build(BuildContext context) {
    return IconButton.outlined(
      style: _getStyle(context),
      onPressed: onPressed,
      icon: icon,
    );
  }
}
