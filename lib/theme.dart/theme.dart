import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
// ignore: non_constant_identifier_names
Color scaffold_theme = Colors.white,
    // ignore: non_constant_identifier_names
    container_theme = Colors.white,
    // ignore: non_constant_identifier_names
    secondary_text = Colors.grey[400]!,
    // ignore: non_constant_identifier_names
    sky_color = const Color(0xFF07aaed),
    // ignore: non_constant_identifier_names
    blue_color = const Color(0xFF37B8ED),
    // ignore: non_constant_identifier_names
    card_color = const Color(0xFFf4f4f4),
    // ignore: non_constant_identifier_names
    yellow_color = const Color(0xFFF8E200),
    // ignore: non_constant_identifier_names
    orange_color = const Color(0xFF332c2c), // Default Orange
    // ignore: non_constant_identifier_names
    icon_color = const Color(0xFFF77B1C), // Default Icon Orange
    // ignore: non_constant_identifier_names
    red_color = Colors.red,
    // ignore: non_constant_identifier_names
    gray_color = const Color(0xFFE1E1E1);

// For holding logo dynamically
String? logoUrl;

// ignore: non_constant_identifier_names
LinearGradient card_gradient = const LinearGradient(
  colors: [
    Color(0xFFE1E1E1), // Light gray
    Color(0xFFBDBDBD), // Soft silver
    Color(0xFFC9C9C9), // Slightly darker gray
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  stops: [0.1, 0.5, 1],
);

// ignore: non_constant_identifier_names
ButtonStyle get Elevated_Button_style => ElevatedButton.styleFrom(
      backgroundColor: blue_color,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

Color parseColor(String colorString) {
  colorString = colorString.trim().toLowerCase();

  if (colorString.startsWith("#")) {
    final hex = colorString.substring(1);
    return Color(int.parse("0xFF$hex"));
  }

  if (colorString.startsWith("rgb")) {
    final rgbValues = colorString
        .replaceAll(RegExp(r'[^\d,]'), '')
        .split(',')
        .map((e) => int.parse(e.trim()))
        .toList();
    return Color.fromARGB(255, rgbValues[0], rgbValues[1], rgbValues[2]);
  }

  switch (colorString) {
    case "red":
      return Colors.red;
    case "green":
      return Colors.green;
    case "blue":
      return Colors.blue;
    case "yellow":
      return Colors.yellow;
    case "black":
      return Colors.black;
    case "white":
      return Colors.white;
    case "orange":
      return Colors.orange;
    case "purple":
      return Colors.purple;
    case "pink":
      return Colors.pink;
    case "grey":
    case "gray":
      return Colors.grey;
    case "cyan":
      return Colors.cyan;
    case "teal":
      return Colors.teal;
    case "indigo":
      return Colors.indigo;
    case "brown":
      return Colors.brown;
  }

  return const Color(0xFFF77B1C); // Default orange fallback
}

onChangedHandler(bool? value, dynamic sacco, Function setState) async {
  if (value == true) {
    setState(() {
      if (sacco?.customSidebarBg != null) {
        orange_color = parseColor(sacco!.customSidebarBg!);
        icon_color = parseColor(sacco.customSidebarBg!);
      }
      if (sacco?.logoUrl != null) {
        logoUrl = sacco.logoUrl;
      }
    });

    // Save data to secure storage
    await secureStorage.write(key: "entityId", value: sacco?.entityId);

    if (sacco?.customSidebarBg != null) {
      await secureStorage.write(
          key: "customSidebarBg", value: sacco.customSidebarBg);
    }

    if (sacco?.logoUrl != null) {
      await secureStorage.write(key: "logoUrl", value: sacco.logoUrl);
    }
  }
}
Future<void> loadThemeData() async {
  String? savedColor = await secureStorage.read(key: "customSidebarBg");
  String? savedLogo = await secureStorage.read(key: "logoUrl");

  if (savedColor != null) {
    orange_color = parseColor(savedColor);
    icon_color = parseColor(savedColor);
  }

  if (savedLogo != null) {
    logoUrl = savedLogo;
  }
}
