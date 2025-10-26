import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/loans/product/bloc/product_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/data/responses/loan_laccount_isting_response.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/pages/loans/loanrepayment.dart';
// ignore: library_prefixes
import 'package:login_sinup_ui/theme.dart/theme.dart' as AppColors;
import 'package:login_sinup_ui/theme.dart/theme.dart';

class MyCardPage extends StatefulWidget {
  const MyCardPage({super.key});

  @override
  State<MyCardPage> createState() => _MyCardPageState();
}

class _MyCardPageState extends State<MyCardPage> {
  final ProductBloc productBloc = ProductBloc();
  String phoneNumber = '';
  bool isLoading = false;
  bool balanceVisible = true; // Toggle loan balance visibility

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    String phoneNumber = await UserData.getUserData().then(
      (data) => data['phoneNumber'] ?? 'N/A',
    );
    if (phoneNumber != 'N/A') {
      setState(() {
        this.phoneNumber = phoneNumber;
        isLoading = true;
      });
      productBloc.add(ProductLoanEvent(phoneNumber: phoneNumber));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductBloc, ProductState>(
      bloc: productBloc,
      listenWhen: (previous, current) => current is ProductActionState,
      buildWhen: (previous, current) => current is! ProductActionState,
      listener: (context, state) {
        if (state is ProductErrorState) {
          setState(() => isLoading = false);
        }
      },
      builder: (context, state) {
        String accountBalance = '';
        LoanAccountListResponse? loanAccountListResponse;

        if (state is MyLoanProductsSuccess) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() => isLoading = false);
          });
          accountBalance = state.accountBalanceResponse.loanBalance;
          loanAccountListResponse = state.loanAccountResponse;
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    // Black Rounded Header
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 220,
                          width: double.infinity,
                          padding: const EdgeInsets.only(
                            top: 0,
                            left: 16,
                            right: 16,
                          ),
                          decoration: BoxDecoration(
                            color: orange_color,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Back Icon + Title
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const MainPage(selectedIndex: 1),
                                          ),
                                        );
                                      },
                                      child: Image.asset(
                                        'assets/images/back.png',
                                        height: 24,
                                        width: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const Text(
                                      "My Loan Accounts",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Notification Icon
                              Image.asset(
                                'assets/images/noti.png',
                                height: 24,
                                width: 24,
                              ),
                            ],
                          ),
                        ),

                        // Yellow Balance Card Positioned
                        Positioned(
                          left: 20,
                          right: 20,
                          bottom: -70, // overlap below black container
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                            decoration: BoxDecoration(
                              color: AppColors.yellow_color,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  // ignore: deprecated_member_use
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Total Loan Balance: ",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          balanceVisible = !balanceVisible;
                                        });
                                      },
                                      child: Image.asset(
                                        'assets/images/eye.png',
                                        height: 20,
                                        width: 20,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  balanceVisible ? accountBalance : "****",
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 50), // space after overlap

                    // Loan Accounts List
                    if (loanAccountListResponse != null)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: loanAccountListResponse.loanAccounts.length,
                        itemBuilder: (context, index) {
                          final product = loanAccountListResponse!.loanAccounts[index];
                          return buildLoanCard(
                            product.accountName.toString(),
                            product.accountBalance.toString(),
                            product.accountNumber,
                          );
                        },
                      )
                    else
                      const Center(child: Text("No loan accounts found")),

                    const SizedBox(height: 30), // padding at bottom
                  ],
                ),
              ),

              // Loading overlay
              if (isLoading)
                Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.5,
                    padding: const EdgeInsets.all(12),
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Loading...",
                          style: TextStyle(color: Colors.black),
                        ),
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

Widget buildLoanCard(String name, String balance, String accountNumber) {
  return GestureDetector(
    onTap: () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context2) => LoanRepayment(
            accountNumber: accountNumber,
            phoneNumber: phoneNumber,
            amount: balance,
          ),
        ),
      );
    },
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 130,
      child: Stack(
        children: [
          // Background image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/cards.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),

          // Add an opacity overlay on top of the image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              // ignore: deprecated_member_use
              color: AppColors.blue_color.withOpacity(0.5),
            ),
          ),

          // Content on top of image + overlay
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Loan info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Loan Balance: $balance",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "$accountNumber Repayment",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),

                // Forward arrow icon
                Image.asset(
                  'assets/images/forward.png',
                  height: 35,
                  width: 35,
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
