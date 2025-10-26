import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class TextName extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final bool readOnly;

  const TextName(
    this.title, {
    super.key,
    required this.controller,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.picture_in_picture_alt_rounded, color: blue_color),
        hintText: title,
        hintStyle: TextStyle(color: secondary_text),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: blue_color, width: 2.0),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
