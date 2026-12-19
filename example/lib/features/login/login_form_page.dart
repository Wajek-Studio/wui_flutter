import 'package:flutter/material.dart';
import 'package:wui_flutter/page/page.dart';

class LoginFormPage extends StatefulWidget {
  const LoginFormPage({super.key});

  @override
  State<LoginFormPage> createState() => _LoginFormPageState();
}

class _LoginFormPageState extends State<LoginFormPage> {
  @override
  Widget build(BuildContext context) {
    return const WuiPage(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Sign In", style: TextStyle(
                fontSize: 28
              )),
              SizedBox(height: 16),
              Text("Masukkan username dan password anda untuk memulai menggunakan aplikasi"),
              SizedBox(height: 48),
              TextField(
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
              SizedBox(height: 24),
              TextField(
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
              )
            ],
          )
        ),
      )
    );
  }
}