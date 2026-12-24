import 'package:flutter/material.dart';
import 'package:wui_flutter/list/list_tile_enums.dart';
import 'package:wui_flutter/styles/typography.dart';

class WuiListTileStyles {
  static BorderRadius borderRadius(WuiListTilePosition? position) {
    switch (position) {
      case WuiListTilePosition.top:
        return const BorderRadius.vertical(
          top: Radius.circular(16),
          bottom: Radius.circular(4),
        );
      case WuiListTilePosition.center:
        return BorderRadius.circular(4);
      case WuiListTilePosition.bottom:
        return const BorderRadius.vertical(
          top: Radius.circular(4),
          bottom: Radius.circular(16),
        );
      case null:
        return BorderRadius.zero;
    }
  }

  static Color fillColor(BuildContext context, WuiListTileColor color) {
    final colorScheme = Theme.of(context).colorScheme;
    switch (color) {
      case WuiListTileColor.primary:
        return colorScheme.primaryContainer.withAlpha(120);
      case WuiListTileColor.error:
        return colorScheme.errorContainer.withAlpha(120);
      case WuiListTileColor.normal:
        return colorScheme.onSurface.withAlpha(20);
    }
  }

  static TextStyle overlineStyle(BuildContext context) {
    return WuiTypography.listTileOverlineStyle.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }

  static TextStyle titleStyle(BuildContext context) {
    return WuiTypography.listTileTitleStyle.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
    );
  }

  static TextStyle subTitleStyle(BuildContext context) {
    return WuiTypography.listTileSubTitleStyle.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }

  static TextStyle trailingStyle(BuildContext context) {
    return WuiTypography.listTileTrailingStyle.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }
}
