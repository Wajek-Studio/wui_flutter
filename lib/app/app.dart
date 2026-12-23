import 'package:flutter/material.dart';
import 'package:wui_flutter/themes/default.dart';
import 'package:wui_flutter/wui_flutter.dart';

class WuiApp extends StatelessWidget {
  final String? title;
  final Widget? home;
  final Color? primaryColor;
  final ScrollBehavior? scrollBehavior;

  final ThemeData? theme;
  final ThemeData? darkTheme;

  const WuiApp({
    super.key,
    this.scrollBehavior,
    this.title,
    this.home,
    this.primaryColor,
    this.theme,
    this.darkTheme
  });

  @override
  Widget build(BuildContext context) {
    var defaultTextTheme = ThemeData().textTheme;

    return MaterialApp(
        scrollBehavior: scrollBehavior,
        title: title ?? "",
        home: home,
        theme: theme ?? WuiDefaultTheme(defaultTextTheme).light(),
        darkTheme: darkTheme ?? WuiDefaultTheme(defaultTextTheme).light());
  }
}
