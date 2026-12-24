import 'package:flutter/material.dart';
import 'package:wui_flutter/list/list_tile_base.dart';
import 'package:wui_flutter/list/list_tile_enums.dart';

class WuiListTile extends StatelessWidget {
  final void Function()? onTap;
  final Widget? overline;
  final Widget? title;
  final Widget? subTitle;
  final Widget? leading;
  final Widget? trailing;
  final EdgeInsets? padding;
  final Color? fillColor;
  final WuiListTileColor color;
  final WuiListTilePosition? position;
  final BorderRadius? borderRadius;
  final Widget? bottom;
  final double titleSpacing;

  const WuiListTile({
    super.key,
    this.borderRadius,
    this.onTap,
    this.overline,
    this.title,
    this.subTitle,
    this.leading,
    this.trailing,
    this.padding,
    this.fillColor,
    this.color = WuiListTileColor.normal,
    this.position,
    this.bottom,
    this.titleSpacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    return WuiListTileBase(
      onTap: onTap,
      leading: leading,
      overline: overline,
      title: title,
      subTitle: subTitle,
      trailing: trailing,
      bottom: bottom,
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: 16,
            vertical: overline != null ? 12 : 8,
          ),
      contentVerticalPadding: overline != null ? 0 : 6,
      fillColor: fillColor,
      color: color,
      position: position,
      borderRadius: borderRadius,
      titleSpacing: titleSpacing,
    );
  }
}
