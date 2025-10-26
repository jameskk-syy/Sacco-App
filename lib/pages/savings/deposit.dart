import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/savings/bloc/savemoney_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/top_up_sheet.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:top_snackbar/top_snackbar.dart';

class DepositSavings extends StatefulWidget {
  const DepositSavings({super.key});

  @override
  State<DepositSavings> createState() => _DepositSavingsState();
}

class _DepositSavingsState extends State<DepositSavings> {
  String selectedProvider = 'M-Pesa';
  Map<String, String> userData = {};
  final SavemoneyBloc _savemoneyBloc = SavemoneyBloc();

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
    return BlocConsumer<SavemoneyBloc, SavemoneyState>(
      bloc: _savemoneyBloc,
      buildWhen: (previous, current) => current is! SavemoneyActionState,
      listenWhen: (previous, current) => current is SavemoneyActionState,
      listener: (context, state) {},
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
                                builder: (context) =>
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
                        const SizedBox(width: 16),
                        // Title
                        const Text(
                          "Make A Deposit",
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
                        "Please select the MODE of deposit",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      // M-Pesa Option
                      PaymentOption(
                        image: "assets/bank_of_america.jpg",
                        title: "M-Pesa",
                        isSelected: selectedProvider == 'M-Pesa',
                        onTap: () {
                          setState(() {
                            selectedProvider = 'M-Pesa';
                          });
                          _onProviderSelected();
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

  /// Trigger the modal bottom sheet when a provider is selected
  void _onProviderSelected() {
    showBarModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) => TopUpBottomSheet(
        selectedProvider: selectedProvider,
        image: getImageForProvider(selectedProvider),
        account: getAccountForProvider(selectedProvider),
        onSubmit: (String phone, double amount) {
          CustomTopSnackbar.show(
            context,
            "Processing your request...",
            leadingIcon: Icons.error,
            backgroundColor: Colors.green,
          );
          _savemoneyBloc.add(
            SavemoneyActionEvent(
              phoneNumber: phone,
              amount: amount.toString(),
            ),
          );
        },
      ),
    );
  }

  /// Get correct account for the selected provider
  String getAccountForProvider(String provider) {
    if (provider == 'M-Pesa') {
      return userData['phoneNumber'] ?? '';
    }
    return '';
  }

  /// Get correct image for the selected provider
  String getImageForProvider(String provider) {
    if (provider == 'M-Pesa') {
      return 'assets/bank_of_america.jpg';
    }
    return 'assets/images/default.png';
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
              child: isSelected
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
