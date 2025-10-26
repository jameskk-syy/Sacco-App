import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class FooterWidgets extends StatefulWidget {
  const FooterWidgets({super.key});

  @override
  State<FooterWidgets> createState() => _FooterWidgetsState();
}

class _FooterWidgetsState extends State<FooterWidgets> {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String? saccoName;

  @override
  void initState() {
    super.initState();
    _loadLogo();
  }

  Future<void> _loadLogo() async {
    String? savedSacco = await secureStorage.read(key: "saccoName");
    if (!mounted) return; // Avoid setState() if widget is disposed
    setState(() {
      saccoName = savedSacco;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSaccoName = saccoName != null && saccoName!.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            hasSaccoName ? saccoName! : "ncbagroup.com",
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
          const SizedBox(width: 8),
          if (!hasSaccoName) 
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              color: yellow_color,
              child: const Text(
                "Go for it",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
