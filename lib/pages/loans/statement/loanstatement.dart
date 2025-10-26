import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/loans/ministatement/bloc/loan_accounts_dart_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/data/responses/loan_laccount_isting_response.dart';
import 'package:login_sinup_ui/pages/loans/statement/ministatement/ministatement.dart';
import 'package:login_sinup_ui/pages/transfer_money.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class LoanMiniStatement extends StatefulWidget {
  final String action;

  const LoanMiniStatement({super.key, required this.action});

  @override
  State<LoanMiniStatement> createState() => _LoanMiniStatementState();
}

class _LoanMiniStatementState extends State<LoanMiniStatement> {
  final LoanAccountsDartBloc _loanAccountsDartBloc = LoanAccountsDartBloc();
  Map<String, String> userData = {};
  String phoneNumber = "";

  Future<void> getUserInfo() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
      _loanAccountsDartBloc.add(
        LaonAccountsInitialEvent(phoneNumber: userData['phoneNumber'] ?? ''),
      );
      setState(() {
        phoneNumber = userData['phoneNumber'] ?? '';
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoanAccountsDartBloc, LoanAccountsDartState>(
      bloc: _loanAccountsDartBloc,
      listenWhen: (previous, current) => current is LoanAccountsActionState,
      buildWhen: (previous, current) => current is! LoanAccountsActionState,
      listener: (context, state) {
        if (state is LoanAccountsActionState) {
          // handle actions
        }
      },
      builder: (context, state) {
        Widget bodyContent;

        if (state is LoanAccountsLoadingState) {
          bodyContent = Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SpinKitThreeInOut(color: orange_color, size: 50.0),
                SizedBox(height: 16),
                Text(
                  "Please wait, while loading...",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          );
        } else if (state is LoanAccountsLoadedState) {
          bodyContent = statementList(state.loanAccounts, widget.action);
        } else {
          bodyContent = const Center(child: Text('No loan account found'));
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(100.0),
            child: AppBar(
              backgroundColor: orange_color,
              title: const Text(
                "Loan Accounts",
                style: TextStyle(color: Colors.white),
              ),
              iconTheme: const IconThemeData(color: Colors.white),
              leading: IconButton.outlined(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TransferMoney(),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_back_ios_new),
              ),
              centerTitle: true,
            ),
          ),

          body: bodyContent,
        );
      },
    );
  }

  Widget statementList(LoanAccountListResponse loanAccounts, String? action) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: loanAccounts.loanAccounts.length,
      itemBuilder: (BuildContext context, int index) {
        final item = loanAccounts.loanAccounts[index];
        return ministatementCard(item, action);
      },
    );
  }

  Widget ministatementCard(LoanAccounts item, String? action) {
    String rawBalance = item.accountBalance.toString()  ;
    double parsedBalance = double.tryParse(rawBalance) ?? 0.0;
    String amount = parsedBalance.abs().toStringAsFixed(2);
    return Card(
      margin: EdgeInsets.only(bottom: 10, right: 5, left: 5),
      color: gray_color,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Account Number",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.accountNumber,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Account Name",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.accountName,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Balance
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Account Balance",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      amount.toString(),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    String accountNumber = item.accountNumber;
                    if (action == "Mini Statement") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => LoanAccountStatement(accountNumber),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.visibility),
                  label: Text('View'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange_color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
