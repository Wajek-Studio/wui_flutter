import 'package:example/features/login/login_form_page.dart';
import 'package:flutter/material.dart';
import 'package:wui_flutter/wui_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {  

  @override
  Widget build(BuildContext context) {  
    var textTheme = ThemeData().textTheme;

    return MaterialApp(
      theme: WuiDefaultTheme(textTheme).light(),
      darkTheme: WuiDefaultTheme(textTheme).dark(),
      title: 'Flutter Demo',
      home: const LoginFormPage()
    );
  }
}

