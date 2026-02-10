import 'package:flutter/material.dart';

Widget customTextField({
  required String hint,
  required IconData icon,
  Function(String) ?onChange,
   String ?label,
  bool obscure = false,
  bool readOnly = false, 
  TextInputType keyboardType = TextInputType.text,
}) {
  return TextField(
  onChanged: onChange,
    readOnly: readOnly, 
    keyboardType: keyboardType,
    obscureText: obscure,
    decoration: InputDecoration(
      prefixIcon: Icon(icon, color: Colors.orange),
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.white.withOpacity(.85),
      labelStyle: TextStyle(color: Colors.orange),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.orange.withOpacity(.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.orange, width: 1.4),
      ),
    ),
  );
}
