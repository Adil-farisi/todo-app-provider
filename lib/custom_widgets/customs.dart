import 'package:flutter/material.dart';

class CustomLoginField extends StatelessWidget {
  String label;
  Color color;
  bool obscure;
   CustomLoginField({super.key,
  required this.label,
    this.color = Colors.teal,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        fillColor: color,

        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
