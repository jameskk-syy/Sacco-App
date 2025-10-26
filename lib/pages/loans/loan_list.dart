// ignore: unnecessary_import
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/loans/product/bloc/product_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/loan_application.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class LoanLIst extends StatefulWidget {
  const LoanLIst({super.key});

  @override
  State<LoanLIst> createState() => _LoanLIstState();
}

class _LoanLIstState extends State<LoanLIst> {
  double loanAmount = 0;
  final ProductBloc productBloc = ProductBloc();
  String phoneNumbers = '';
  bool isLoading = false;
  bool errorState = false;

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    String phoneNumber = await UserData.getUserData().then(
      (value) => value['phoneNumber'] ?? '',
    );

    if (phoneNumber.isNotEmpty) {
      setState(() {
        phoneNumbers = phoneNumber;
        isLoading = true;
        errorState = false;
      });
      productBloc.add(ProductInitialEvent(phoneNumber: phoneNumber));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: orange_color,
        leading: IconButton.outlined(
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          "Loan Application",
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 226, 227, 228),
      body: BlocConsumer<ProductBloc, ProductState>(
        bloc: productBloc,
        buildWhen: (previous, current) => current is! ProductActionState,
        listenWhen: (previous, current) => current is ProductActionState,
        listener: (context, state) {
          if (state is ProductErrorState) {
            setState(() {
              isLoading = false;
              errorState = true;
            });
          }
        },
        builder: (context, state) {
          // Show loading
          if (isLoading) {
            if (state is ProductSuccessState) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    isLoading = false;
                    errorState = false;
                  });
                }
              });
            }

            return const Center(
              child: SpinKitFadingCircle(color: Colors.orange, size: 50.0),
            );
          }

          // Show error message
          if (errorState) {
            return const Center(child: Text("No data available"));
          }

          // Show success UI
          if (state is ProductSuccessState) {
            return buildLoanContent(context, state);
          }

          return const Center(child: Text("No data available"));
        },
      ),
    );
  }

  /// Builds the loan content UI
  Widget buildLoanContent(BuildContext context, ProductSuccessState state) {
    final loans = state.productsListResponse.loans;
    final maxAmount =
        (loans.isNotEmpty ? loans[0].maxApplicationAmount : 0);
    final limit = double.tryParse(state.checkLimitResponse.limit) ?? 0;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            decoration: BoxDecoration(
              color: orange_color,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Loan Amount Limit Box
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Loan Limit Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Loan Amount Limit",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              state.checkLimitResponse.limit,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Loan Amount Slider Values
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(loanAmount.toStringAsFixed(0)),
                          Text(maxAmount.toString()),
                        ],
                      ),

                      // Slider
                      Stack(
                        children: [
                          Slider(
                            min: 0,
                            max: maxAmount > 0 ? maxAmount.toDouble() : 1,
                            value: loanAmount.clamp(0, maxAmount.toDouble()),
                            activeColor: Colors.green,
                            onChanged: (value) {
                              setState(() {
                                loanAmount = value;
                              });
                            },
                          ),
                          // Limit marker
                          if (maxAmount > 0)
                            Positioned(
                              left:
                                  (limit / maxAmount) *
                                  (MediaQuery.of(context).size.width - 48),
                              top: 0,
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.red,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      "Limit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Our Loan Products",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          const SizedBox(height: 10),

          loans.isEmpty
              ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No loan products available"),
                ),
              )
              : ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children:
                    loans
                        .map(
                          (loan) => buildReasonTile(
                            loan.productName,
                            loan.maxApplicationAmount.toString(),
                            loan.maxRepaymentPeriod.toString(),
                          ),
                        )
                        .toList(),
              ),
        ],
      ),
    );
  }

  /// Loan item tile
  Widget buildReasonTile(String title, String amount, String duration) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: icon_color,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.book, color: Colors.white),
          ),
          title: Text(title, style: const TextStyle(fontSize: 14)),
          subtitle: Text(
            "Up to $amount · $duration repayment",
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            showBarModalBottomSheet(
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder:
                  (context) => LoanApplication(
                    selectedProvider: "Apply for $title",
                    image: "",
                    productName: title,
                    account: phoneNumbers,
                    onSubmit: (String phone, double amount) {},
                  ),
            );
          },
        ),
      ),
    );
  }
}
