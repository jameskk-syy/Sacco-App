import 'package:flutter/material.dart';
import 'package:login_sinup_ui/pages/loans/loan_list.dart';
import 'package:login_sinup_ui/pages/savings/deposit.dart';
import 'package:login_sinup_ui/pages/withdrawal/withdrawal.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

import '../pages/transfer_money.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        height: 100,
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ActionButton(
              icon: 'deposit.png',
              label: 'Deposit',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DepositSavings()),
              ),
              iconColor: icon_color,
            ),
            ActionButton(
              icon: 'statement.png',
              iconColor: icon_color,
              label: 'Statements',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TransferMoney()),
                );
              },
            ),
            ActionButton(
              icon: 'withdraw.png',
              label: 'Withdraw',
              iconColor: icon_color,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context2) => WithDrawMoney()),
                );
              },
            ),
            ActionButton(
              icon: 'loans.png',
              label: 'Loans',
              iconColor: icon_color,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoanLIst()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    required this.iconColor,
  });

  final String icon;
  final String label;
  final Color iconColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(20), // Padding around the icon
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle, // Circular outline
              border: Border.all(
                color: blue_color, // Outline color
                width: 1,
              ),
            ),
            child: Image.asset(
              "assets/images/$icon",
              width: 28,
              height: 28,
              color: iconColor, // Icon color
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        )
      ],
    );
  }
}
