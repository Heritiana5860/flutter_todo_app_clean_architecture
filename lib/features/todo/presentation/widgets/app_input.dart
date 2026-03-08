import 'package:flutter/material.dart';

class AppInput extends StatelessWidget {
  const AppInput({super.key, this.controller, this.labelText, this.validator});

  final TextEditingController? controller;
  final String? labelText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.grey[500]),
        filled: true,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue[800]!),
        ),
        enabled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue[800]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue[800]!),
        ),
      ),
      validator: validator,
    );
  }
}
