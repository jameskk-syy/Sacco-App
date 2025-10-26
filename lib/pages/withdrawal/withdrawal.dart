import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/withdraw/bloc/withdraws_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/withdrawal/bottomsheet.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class WithDrawMoney extends StatefulWidget {
  const WithDrawMoney({super.key});

  @override
  State<WithDrawMoney> createState() => _WithDrawMoneyState();
}

class _WithDrawMoneyState extends State<WithDrawMoney> {
  String selectedProvider = 'M-Pesa';
  bool isLoading = false;
  Map<String, String> userData = {};
  final WithdrawsBloc withdrawsBloc = WithdrawsBloc();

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
    return BlocConsumer<WithdrawsBloc, WithdrawsState>(
      bloc: withdrawsBloc,
      listenWhen: (previous, current) => current is WithdrawActionState,
      buildWhen: (previous, current) => current is! WithdrawActionState,
      listener: (context, state) {
        if (state is WithdrawsSuccessState) {
          showTopSnackBar(
            Overlay.of(context),
            const CustomSnackBar.success(
              message: "Withdraw was successful",
            ),
          );
          setState(() {
            isLoading = false;
          });
        } else if (state is WithdrawsErrorState) {
          showTopSnackBar(
            Overlay.of(context),
            const CustomSnackBar.error(
              message: "Withdraw was not successful",
            ),
          );
          setState(() {
            isLoading = false;
          });
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: orange_color,
              body: Column(
                children: [
                  // Top Header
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
                        // Back button and title
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Image.asset(
                                'assets/images/back.png',
                                height: 35,
                                width: 35,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Text(
                              "Withdraw Money",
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
                            "Mobile Wallet Transfer",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 30),

                          // M-PESA Option
                          InkWell(
                            onTap: () {
                              setState(() {
                                selectedProvider = 'M-Pesa';
                              });
                              _openWithdrawSheet(context, "M-Pesa");
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/bank_of_america.jpg',
                                    width: 40,
                                    height: 40,
                                  ),
                                  const SizedBox(width: 15),
                                  const Text(
                                    "M-Pesa",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const Spacer(),
                                  // Radio indicator
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.black, width: 2),
                                    ),
                                    child: selectedProvider == 'M-Pesa'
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
                          ),
                          const Divider(thickness: 1, color: Colors.black54),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Loading overlay
            if (isLoading)
              Container(
                color: Colors.black54,
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SpinKitCircle(
                        color: Colors.orange,
                        size: 60.0,
                      ),
                      SizedBox(height: 16),
                      Text(
                        "",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Open bottom sheet when provider tapped
  void _openWithdrawSheet(BuildContext context, String provider) {
    showBarModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => WithDrawSheet(
        selectedProvider: provider,
        image: getImageForProvider(provider),
        account: getAccountForProvider(provider),
        onSubmit: (String phone, double amount) {
          setState(() {
            isLoading = true;
          });
          withdrawsBloc.add(
            WithdrawButtonClicked(
              phoneNumber: phone,
              amount: amount.toString(),
            ),
          );
        },
      ),
    );
  }

  /// Map provider to account
  String getAccountForProvider(String provider) {
    switch (provider) {
      case 'Airtel Money':
        return userData['phoneNumber'] ?? '';
      case 'M-Pesa':
        return userData['phoneNumber'] ?? '';
      default:
        return 'M-Pesa';
    }
  }

  /// Map provider to image
  String getImageForProvider(String provider) {
    switch (provider) {
      case 'M-Pesa':
        return 'assets/bank_of_america.jpg';
      case 'Airtel Money':
        return 'assets/bank_of_america.jpg';
      default:
        return 'assets/bank_of_america.jpg';
    }
  }
}
