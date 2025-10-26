import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/loans/pay-loan/widgets/bloc/loan_repayment_dart_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/pages/loans/widgets/loan_sheet.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:top_snackbar/top_snackbar.dart';

class LoanRepayment extends StatefulWidget {
  final String phoneNumber;
  final String accountNumber;
  final String amount;

  const LoanRepayment({
    super.key,
    required this.phoneNumber,
    required this.accountNumber,
    required this.amount,
  });

  @override
  State<LoanRepayment> createState() => _LoanRepaymentState();
}

class _LoanRepaymentState extends State<LoanRepayment> {
  String selectedProvider = 'M-Pesa';
  Map<String, String> userData = {};
  final LoanRepaymentDartBloc _loanRepaymentDartBloc = LoanRepaymentDartBloc();

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userData = await UserData.getUserData();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoanRepaymentDartBloc, LoanRepaymentDartState>(
      bloc: _loanRepaymentDartBloc,
      buildWhen: (previous, current) => current is! LoanReymentDartActionState,
      listenWhen: (previous, current) => current is LoanReymentDartActionState,
      listener: (context, state) {
        if (state is LoanRepaymentErrorState) {
          if(selectedProvider != "M-Pesa"){
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
          }
        } else if (state is LoanRepaymentSuccessState) {
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.info,
            backgroundColor: Colors.green,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: orange_color,
          body: Column(
            children: [
              // Top header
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
                    // Back button
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        const MainPage(selectedIndex: 1),
                              ),
                            );
                          },
                          child: Image.asset(
                            'assets/images/back.png',
                            height: 35,
                            width: 35,
                          ),
                        ),
                        SizedBox(width: 16),
                        // Title
                        const Text(
                          "Loan Repayment",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    // Notification icon
                    Image.asset(
                      'assets/images/noti.png',
                      height: 30,
                      width: 30,
                    ),
                  ],
                ),
              ),

              // White rounded container
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 30,
                  ),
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
                        "Please select the MODE of loan Repayment",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14, color: Colors.black87),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // M-PESA Option
                      PaymentOption(
                        image: "assets/us_bank.png.jpg",
                        title: "M-PESA",
                        isSelected: selectedProvider == 'M-Pesa',
                        onTap: () {
                          setState(() {
                            selectedProvider = 'M-Pesa';
                          });
                          _openLoanSheet(context, "M-Pesa");
                        },
                      ),
                      const Divider(thickness: 1, color: Colors.black54),

                      // My Savings Option
                      PaymentOption(
                        image: "assets/images/black.png",
                        title: "My Savings",
                        isSelected: selectedProvider == 'My Savings',
                        onTap: () {
                          setState(() {
                            selectedProvider = 'My Savings';
                          });
                          _openLoanSheet(context, "My Savings");
                        },
                      ),
                      const Divider(thickness: 1, color: Colors.black54),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Opens the loan sheet and triggers the repayment
  void _openLoanSheet(BuildContext context, String provider) {
    showBarModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => LoanSheetPay(
            selectedProvider: provider,
            image: getImageForProvider(provider),
            amount: widget.amount.toString(),
            account: getAccountForProvider(provider),
            onSubmit: (String phone, double amount, String repaymentMethods) {
              CustomTopSnackbar.show(
                context,
                "Processing your request...",
                leadingIcon: Icons.error,
                backgroundColor: Colors.green,
              );

              if (provider == "My Savings") {
                _loanRepaymentDartBloc.add(
                  LoanRepaymentDartSavingsEvent(
                    accountNumber: widget.accountNumber,
                    phoneNumber: widget.phoneNumber,
                    amount: amount.toString(),
                  ),
                );
              } else if (provider == "M-Pesa") {
                _loanRepaymentDartBloc.add(
                  LoanRepyamentDartMobileEvent(
                    accountNumber: widget.accountNumber,
                    phoneNumber: widget.phoneNumber,
                    amount: amount.toString(),
                  ),
                );
              }
            },
          ),
    );
  }

  String getAccountForProvider(String provider) {
    switch (provider) {
      case 'My Savings':
        return userData['phoneNumber'] ?? 'My Savings';
      case 'M-Pesa':
        return userData['phoneNumber'] ?? '';
      default:
        return 'M-Pesa';
    }
  }

  String getImageForProvider(String provider) {
    switch (provider) {
      case 'M-Pesa':
        return 'assets/mpesa.png';
      case 'My Savings':
        return 'assets/savings.png';
      default:
        return 'assets/default.png';
    }
  }
}

class PaymentOption extends StatelessWidget {
  final String image;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.image,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Image.asset(image, width: 40, height: 40),
            const SizedBox(width: 15),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),
            // Custom radio indicator
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child:
                  isSelected
                      ? Center(
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black,
                          ),
                        ),
                      )
                      : null,
            ),
          ],
        ),
      ),
    );
  }
}
