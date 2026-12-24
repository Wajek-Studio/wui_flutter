import 'package:example/features/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:wui_flutter/form_fields/form_field.dart';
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
              const WuiFormField(
                labelText: "Username",
              ),
              const SizedBox(height: 24),
              const WuiFormField(
                labelText: "Password",
                obscureText: true,
              ),
              const SizedBox(height: 32),
              WuiFilledButton(
                size: WuiButtonSize.large,
                color: WuiButtonColor.primary,
                child: const Text("Masuk"),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomePage(),
                    ),
                  );
                }
              )
            ],
          )
        ),
      )
    );
  }
}