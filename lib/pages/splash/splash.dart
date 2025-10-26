import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/pages/auth/login_page.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String? logoBase64;

  @override
  void initState() {
    super.initState();
    _loadLogo();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  Future<void> _loadLogo() async {
    String? savedLogo = await secureStorage.read(key: "saccoLogo");

    if (!mounted) return;
    setState(() {
      logoBase64 = savedLogo;
    });
  }

  Widget _buildLogoWidget() {
    if (logoBase64 != null && logoBase64!.isNotEmpty) {
      try {
        // Handle if base64 has prefix "data:image/png;base64,..."
        final base64Str =
            logoBase64!.contains(",")
                ? logoBase64!.split(",").last
                : logoBase64!;
        final bytes = base64Decode(base64Str);

        return ClipOval(
          child: Image.memory(
            bytes,
            width: 128,
            height: 132,
            fit: BoxFit.cover, // cover looks better for circular images
          ),
        );
      } catch (e) {
        // Fallback to NCBA logo if decode fails
        return Image.asset(
          "assets/images/ncbalogo.png",
          width: 128,
          height: 132,
          fit: BoxFit.contain,
        );
      }
    }

    // Default NCBA logo if no saved logo
    return Image.asset(
      "assets/images/ncbalogo.png",
      width: 128,
      height: 132,
      fit: BoxFit.contain,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [_buildLogoWidget(), const SizedBox(height: 16)],
            ),
            const Spacer(),
            const FooterWidgets(),
          ],
        ),
      ),
    );
  }
}
