import 'package:flutter/material.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/pages/loans/statement/loanstatement.dart';
import 'package:login_sinup_ui/pages/savings/statement/ministatement/ministatement.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class TransferMoney extends StatelessWidget {
  const TransferMoney({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: orange_color,
      body: Column(
        children: [
          // ---------- HEADER ----------
          Container(
            color: orange_color,
            padding: const EdgeInsets.only(
              top: 70,
              left: 16,
              right: 16,
              bottom: 60,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button + title
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context2) => const MainPage(selectedIndex: 1),
                          ),
                        );
                      },
                      child: Image.asset(
                        "assets/images/back.png",
                        width: 35,
                        height: 35,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      "Request Statement",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                // Notification icon
                Image.asset(
                  "assets/images/noti.png",
                  width: 30,
                  height: 30,
                ),
              ],
            ),
          ),

          // ---------- WHITE BODY ----------
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Choose account to request statements",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ---------- Request for Savings ----------
                  buildOptionTile(
                    context: context,
                    title: "Request for savings",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context2) => const MiniStatementPage(),
                        ),
                      );
                    },
                  ),

                  // ---------- Request for Loan ----------
                  buildOptionTile(
                    context: context,
                    title: "Request for loan",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context2) => const LoanMiniStatement(
                            action: 'Mini Statement',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- OPTION TILE ----------
  Widget buildOptionTile({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Column(
          children: [
            Row(
              children: [
                // Circular icon
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: icon_color,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.book,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 18),

                // Title
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.grey,
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Divider only (no card border or background)
            const Divider(
              height: 1,
              thickness: 1,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
