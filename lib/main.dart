// ignore_for_file: empty_catches

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/core/services/httpOverrides.dart';
import 'package:login_sinup_ui/pages/splash/splash.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

void main() async {
  // Ensures Flutter bindings are initialized before async calls
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();

  // Wait for theme data to load before starting the app
  await _loadSavedTheme();

  runApp(const MyApp());
}

Future<void> _loadSavedTheme() async {
  try {
    // Load saved color
    String? savedColor = await secureStorage.read(key: "customSidebarBg");
    if (savedColor != null && savedColor.isNotEmpty) {
      orange_color = parseColor(savedColor);
      icon_color = parseColor(savedColor);
    } else {
    }

    // Load saved logo
    String? savedLogo = await secureStorage.read(key: "saccoLogo");
    if (savedLogo != null && savedLogo.isNotEmpty) {
    } else {
    }
  } catch (e) {
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Futura',
      ),
      home: const SplashScreen(),
    );
  }
}
