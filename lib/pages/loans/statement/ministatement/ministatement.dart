import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/loans/ministatement/LoanAccountStatement/bloc/loan_account_ministatement_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/data/responses/loan_mini_statement_response.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class LoanAccountStatement extends StatefulWidget {
  final String accountNumber;

  const LoanAccountStatement(this.accountNumber, {super.key});

  @override
  State<LoanAccountStatement> createState() => _LoanAccountStatementState();
}

class _LoanAccountStatementState extends State<LoanAccountStatement> {
  final LoanAccountMinistatementBloc _loanAccountMinistatementBloc =
      LoanAccountMinistatementBloc();

  Map<String, String> userData = {};
  String phoneNumber = "";

  Future<void> getUserInfo() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
      _loanAccountMinistatementBloc.add(
        LoanAccountMiniststementInitialEvent(
          widget.accountNumber,
          userData['phoneNumber'] ?? '',
        ),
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
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100.0),
        child: AppBar(
          backgroundColor: orange_color,
          title: const Text(
            "Loan Account Statement",
            style: TextStyle(color: Colors.white),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          centerTitle: true,
        ),
      ),

      body: BlocConsumer<
        LoanAccountMinistatementBloc,
        LoanAccountMinistatementState
      >(
        bloc: _loanAccountMinistatementBloc,
        listenWhen:
            (previous, current) =>
                current is LoanAccountMiniStatementActionState,
        buildWhen:
            (previous, current) =>
                current is! LoanAccountMiniStatementActionState,
        listener: (context, state) {},
        builder: (context, state) {
          if (state is LoanAccountMinistatementLoading) {
            return Center(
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
          } else if (state is LoanAccountMinstatementLoadedState) {
            if (state.loanMiniStatementResponse.entries.isEmpty) {
              return const Center(
                child: Text(
                  "No products",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              );
            } else {
              return statementList(state.loanMiniStatementResponse.entries);
            }
          } else if (state is LoanAccountMiniStatementErrorState) {
            return Center(child: Text(state.message));
          }
          return SizedBox(); // fallback widget
        },
      ),
    );
  }

  Widget statementList(List<LoanLoanMiniStatementResponse> entries) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 10),
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        final item = entries[index];
        return ministatementCard(item);
      },
    );
  }

  Widget ministatementCard(LoanLoanMiniStatementResponse item) {
    String rawBalance = item.amount.toString();
    double parsedBalance = double.tryParse(rawBalance) ?? 0.0;
    String amount = parsedBalance.abs().toStringAsFixed(2);
    return Card(
      margin: EdgeInsets.only(bottom: 10, right: 5, left: 5),
      elevation: 2,
      color: gray_color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row with Amount and Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Amount",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(amount, style: TextStyle(fontSize: 13)),
                  ],
                ),
                Text(
                  item.date,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            SizedBox(height: 6),
            // Description
            Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            SizedBox(height: 2),
            Text(item.description, style: TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
