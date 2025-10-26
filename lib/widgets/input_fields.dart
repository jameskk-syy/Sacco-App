import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

// Static label widgets
// ignore: non_constant_identifier_names
var align_email = const Align(
  alignment: Alignment.centerLeft,
  child: Text(
    'Email or Phone Number',
    style: TextStyle(fontWeight: FontWeight.bold),
  ),
);

// ignore: non_constant_identifier_names
var align_password = const Align(
  alignment: Alignment.centerLeft,
  child: Text(
    'Password',
    style: TextStyle(fontWeight: FontWeight.bold),
  ),
);

// Email input widget
// ignore: camel_case_types
class Email_phone extends StatelessWidget {
  final String title;
  final TextEditingController controller;

  const Email_phone(this.title, {super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.email_outlined, color: blue_color),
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

// Password input widget
// ignore: camel_case_types
class password extends StatefulWidget {
  final String title;
  final TextEditingController controller;

  const password(this.title, {super.key, required this.controller});

  @override
  State<password> createState() => _passwordState();
}

// ignore: camel_case_types
class _passwordState extends State<password> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: widget.title,
        prefixIcon: Icon(Icons.lock_outline_rounded, color: blue_color),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: blue_color, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

// Optional field name widget
class FieldName extends StatelessWidget {
  final String title;
  

  const FieldName(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}