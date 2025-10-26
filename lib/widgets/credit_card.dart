import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class CreditCard extends StatefulWidget {
  final String balance;
  final String userName;

  const CreditCard({super.key, required this.balance, required this.userName});

  @override
  State<CreditCard> createState() => _CreditCardState();
}

class _CreditCardState extends State<CreditCard> {
  bool _isBalanceVisible = true;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String? logoBase64;
  String? saccoName;

  @override
  void initState() {
    super.initState();
    _loadLogo();
  }

  /// 🔹 Load logo & sacco name from storage
  Future<void> _loadLogo() async {
    String? savedLogo = await secureStorage.read(key: "saccoLogo");
    String? savedSacco = await secureStorage.read(key: "saccoName");

    if (!mounted) return;

    setState(() {
      logoBase64 = savedLogo;
      saccoName = savedSacco;
    });
  }

  /// 🔹 Handles base64, base64 with prefix, URL, and fallback
  Widget _buildLogoWidget(String? logo) {
    if (logo != null && logo.isNotEmpty) {
      try {
        if (logo.startsWith("data:image")) {
          return Image.asset("assets/images/Group.png", height: 50);
        } else {
          // Try raw base64
          try {
            return Image.asset("assets/images/Group.png", height: 50);
          } catch (_) {
            // Not valid base64 → treat as URL
            return Image.network(
              logo,
              height: 50,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset("assets/images/Group.png", height: 50);
              },
            );
          }
        }
      } catch (e) {
        return Image.asset("assets/images/Group.png", height: 50);
      }
    }
    // Default fallback
    return Image.asset("assets/images/Group.png", height: 50);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 350,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: blue_color, // base color
        image: const DecorationImage(
          image: AssetImage("assets/images/cards.png"), // background wave image
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // 🔹 Logo (top-left)
            Positioned(
              top: 20,
              left: 20,
              child: _buildLogoWidget(logoBase64),
            ),

            // 🔹 Balance Section (top-right)
            Positioned(
              top: 40,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "Available Balance",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isBalanceVisible = !_isBalanceVisible;
                          });
                        },
                        child: Icon(
                          _isBalanceVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          size: 20,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _isBalanceVisible
                            ? "KES ${widget.balance}"
                            : "********",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 Bottom Section (Sacco or Default NCBA)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    saccoName != null && saccoName!.isNotEmpty
                        ? saccoName!
                        : "ncbagroup.com",
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 4),
                  if (saccoName == null || saccoName!.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: yellow_color,
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: const Text(
                        "Go for it",
                        style: TextStyle(
                          color: Colors.black87,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
