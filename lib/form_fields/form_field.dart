import 'package:flutter/material.dart';

class WuiFormField extends StatelessWidget {

  final String? labelText;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final bool obscureText;

  const WuiFormField({
    super.key,
    this.labelText,
    this.controller,
    this.onChanged,
    this.obscureText = false
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      decoration: InputDecoration(
        label: labelText != null ? Text(labelText!) : null,
        border: const OutlineInputBorder(),
        isCollapsed: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 12
        )
      ),
    );
  }
}