import 'package:flutter/material.dart';
import 'package:wui_flutter/list/list_tile_enums.dart';
import 'package:wui_flutter/list/list_tile_styles.dart';

class WuiListTileBase extends StatelessWidget {
  final void Function()? onTap;
  final Widget? leading;
  final Widget? overline;
  final Widget? title;
  final Widget? subTitle;
  final Widget? trailing;
  final Widget? bottom;
  final EdgeInsets? padding;
  final double contentVerticalPadding;
  final Color? fillColor;
  final WuiListTileColor color;
  final WuiListTilePosition? position;
  final BorderRadius? borderRadius;
  final double titleSpacing;

  const WuiListTileBase({
    super.key,
    this.onTap,
    this.leading,
    this.overline,
    this.title,
    this.subTitle,
    this.trailing,
    this.bottom,
    this.padding,
    this.contentVerticalPadding = 0,
    this.fillColor,
    this.color = WuiListTileColor.normal,
    this.position,
    this.borderRadius,
    this.titleSpacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedPadding = padding ??
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    final resolvedBorderRadius =
        borderRadius ?? WuiListTileStyles.borderRadius(position);
    final resolvedFillColor =
        fillColor ?? WuiListTileStyles.fillColor(context, color);

    return Material(
      clipBehavior: Clip.antiAlias,
      color: resolvedFillColor,
      shape: RoundedRectangleBorder(
        borderRadius: resolvedBorderRadius,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: resolvedPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leading != null) leading!,
                  if (leading != null) SizedBox(width: titleSpacing),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: contentVerticalPadding,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (overline != null)
                            DefaultTextStyle(
                              style: WuiListTileStyles.overlineStyle(context),
                              child: overline!,
                            ),
                          if (title != null)
                            DefaultTextStyle(
                              style: WuiListTileStyles.titleStyle(context),
                              child: title!,
                            ),
                          if (subTitle != null)
                            DefaultTextStyle(
                              style: WuiListTileStyles.subTitleStyle(context),
                              child: subTitle!,
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (trailing != null) SizedBox(width: titleSpacing),
                  if (trailing != null)
                    DefaultTextStyle(
                      style: WuiListTileStyles.trailingStyle(context),
                      child: trailing!,
                    ),
                ],
              ),
              if (bottom != null) bottom!,
            ],
          ),
        ),
      ),
    );
  }
}
