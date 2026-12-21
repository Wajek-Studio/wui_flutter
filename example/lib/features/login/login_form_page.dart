import 'package:flutter/material.dart';
import 'package:wui_flutter/buttons/button_enums.dart';
import 'package:wui_flutter/buttons/text_button.dart';
import 'package:wui_flutter/page/page.dart';
import 'package:wui_flutter/wui_flutter.dart';

class LoginFormPage extends StatefulWidget {
  const LoginFormPage({super.key});

  @override
  State<LoginFormPage> createState() => _LoginFormPageState();
}

class _LoginFormPageState extends State<LoginFormPage> {
  @override
  Widget build(BuildContext context) {
    return WuiPage(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Sign In", style: TextStyle(
                fontSize: 28
              )),
              const SizedBox(height: 16),
              const Text("Masukkan username dan password anda untuk memulai menggunakan aplikasi"),
              const SizedBox(height: 48),
              const TextField(
                decoration: InputDecoration(
                  label: Text("Username"),
                  border: OutlineInputBorder(),
                  isCollapsed: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 12
                  )
                ),
              ),
              const SizedBox(height: 24),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  label: Text("Password"),
                  border: OutlineInputBorder(),
                  isCollapsed: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 12
                  )
                ),
              ),
              const SizedBox(height: 32),
              WuiFilledButton(
                size: WuiButtonSize.large,
                color: WuiButtonColor.primary,
                child: const Text("Masuk"),
                onPressed: () {
                
                }
              )
            ],
          )
        ),
      )
    );
  }
}