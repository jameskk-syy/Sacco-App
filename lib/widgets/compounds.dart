import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class Textwidget extends StatelessWidget {
  const Textwidget(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: scaffold_theme,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }
}

class Textwidget1 extends StatelessWidget {
  const Textwidget1(this.description, {super.key});
  final String description;
  @override
  Widget build(BuildContext context) {
    return Text(
      description,
      style: TextStyle(color: Colors.grey[600], fontSize: 14),
      textAlign: TextAlign.center,
    );
  }
}

class Conformationwidget extends StatelessWidget {
  const Conformationwidget(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: scaffold_theme,
        fontSize: 13,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }
}

class MyButton extends StatelessWidget {
  const MyButton(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }
}

var logo = Image.asset(
  'assets/images/ncba.png',
  width: 100,
  height: 90,
  fit: BoxFit.cover,
);
// ignore: non_constant_identifier_names
var logo_name = Text(
  '',
  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
);
