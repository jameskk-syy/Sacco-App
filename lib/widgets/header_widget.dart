import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class HeaderWidgets extends StatefulWidget {
  const HeaderWidgets({super.key});

  @override
  State<HeaderWidgets> createState() => _HeaderWidgetsState();
}

class _HeaderWidgetsState extends State<HeaderWidgets> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String? logoUrl;
  String? saccoName;

  @override
  void initState() {
    super.initState();
    _loadLogo();
  }

  Future<void> _loadLogo() async {
    String? savedLogo = await secureStorage.read(key: "saccoLogo");
    String? savedSacco = await secureStorage.read(key: "saccoName");
    if (!mounted) return; // Avoid setState() if widget is disposed
    setState(() {
      logoUrl = savedLogo;
      saccoName = savedSacco;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: orange_color,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 24, right: 24, top: 80, bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Text Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome to",
                style: TextStyle(
                  color: blue_color,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "${saccoName != null && saccoName!.isNotEmpty ? saccoName : "NCBA SACCO"}\nSYSTEM",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Logo Section
          if (logoUrl != null && logoUrl!.isNotEmpty)
            ClipOval(child: _buildLogoWidget(logoUrl!))
          else
            Image.asset("assets/images/ncba.png", width: 65, height: 67),
        ],
      ),
    );
  }

  /// Helper to build the logo widget
  Widget _buildLogoWidget(String logo) {
    // If it's a Base64 image, decode and show
    if (logo.startsWith('data:image')) {
      try {
        final base64Str = logo.split(',').last;
        final bytes = base64Decode(base64Str);
        return Image.memory(bytes, width: 65, height: 67, fit: BoxFit.cover);
      } catch (e) {
        return Image.asset("assets/images/ncba.png", width: 65, height: 67);
      }
    }

    // Otherwise, treat it as a normal network image
    return Image.network(
      logo,
      width: 65,
      height: 67,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset("assets/images/ncba.png", width: 65, height: 67);
      },
    );
  }
}
