import 'package:flutter/material.dart';
import 'package:login_sinup_ui/core/constants/theme.dart';
import 'package:login_sinup_ui/data/responses/saving_min_response.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class TransactionList extends StatelessWidget {
  final MiniStatementResponse? miniStatementResponse;
  final String rightIcon; // image path passed from parent

  const TransactionList(
    this.miniStatementResponse, {
    super.key,
    required this.rightIcon,
  });

  @override
  Widget build(BuildContext context) {
    final transactions = miniStatementResponse?.entries ?? [];

    return Expanded(
      child: Column(
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "RECENT TRANSACTIONS",
                  style: TextStyle(
                    color: blue_color,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "...",
                  style: TextStyle(
                    color: blue_color,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          // Transaction Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                // ignore: deprecated_member_use
                color: card_color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                elevation: 2,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 20),
                  itemCount: transactions.length,
                  separatorBuilder: (context, index) => Divider(
                    color: whiteColor,
                    thickness: 0.5,
                    indent: 8,
                    endIndent: 8,
                  ),
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];

                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 0,
                      ),

                      leading: Image.asset(
                        rightIcon,
                        height: 24,
                        width: 24,
                      ),

                      title: Text(
                        transaction.description,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      subtitle: Text(
                        transaction.date,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      trailing: Text(
                        transaction.amount,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
