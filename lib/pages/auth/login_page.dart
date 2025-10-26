import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/container.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffold_theme,
      body: ContainerUi('Welcome Back!','Let’s login to continue'),
    );
  }
}