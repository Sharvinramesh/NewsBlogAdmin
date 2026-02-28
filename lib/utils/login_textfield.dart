 import 'package:flutter/material.dart';

Widget buildTextField({
    required String hint,
    required TextEditingController controller,
    String? Function(String?)? validator,
    bool isObscure = false,
  }) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: isObscure,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 18),
        filled: true,
        fillColor:Colors.deepOrange[100],
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }