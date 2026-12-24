import 'package:flutter/material.dart';
import 'package:wui_flutter/list/list_tile_base.dart';
import 'package:wui_flutter/list/list_tile_enums.dart';

class WuiListTileTwoLine extends StatelessWidget {
  final void Function()? onTap;
  final Widget? leading;
  final Widget? title;
  final Widget? subTitle;
  final Widget? trailing;
  final Widget? bottom;
  final EdgeInsets? padding;
  final Color? fillColor;
  final WuiListTileColor color;
  final WuiListTilePosition? position;
  final BorderRadius? borderRadius;
  final double titleSpacing;

  const WuiListTileTwoLine({
    super.key,
    this.onTap,
    this.leading,
    this.title,
    this.subTitle,
    this.trailing,
    this.bottom,
    this.padding,
    this.fillColor,
    this.color = WuiListTileColor.normal,
    this.position,
    this.borderRadius,
    this.titleSpacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    return WuiListTileBase(
      onTap: onTap,
      leading: leading,
      title: title,
      subTitle: subTitle,
      trailing: trailing,
      bottom: bottom,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      contentVerticalPadding: 6,
      fillColor: fillColor,
      color: color,
      position: position,
      borderRadius: borderRadius,
      titleSpacing: titleSpacing,
    );
  }
}
