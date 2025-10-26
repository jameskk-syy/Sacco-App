import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/loans/applyLoan/bloc/apply_loan_bloc.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:top_snackbar/top_snackbar.dart';

class LoanApplication extends StatefulWidget {
  final String selectedProvider;
  final String account;
  final String image;
  final String productName;
  final void Function(String phone, double amount) onSubmit;

  const LoanApplication({
    super.key,
    required this.selectedProvider,
    required this.account,
    required this.productName,
    required this.image,
    required this.onSubmit,
  });

  @override
  State<LoanApplication> createState() => _LoanApplicationState();
}

class _LoanApplicationState extends State<LoanApplication> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final ApplyLoanBloc applyLoanBloc = ApplyLoanBloc();
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    phoneController.text = widget.account;
  }

  void applyLoan() {
    applyLoanBloc.add(
      ApplyLoanRequestEvent(
        phoneNumber: phoneController.text,
        productName: widget.productName,
        amount: amountController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ApplyLoanBloc, ApplyLoanState>(
      bloc: applyLoanBloc,
      listenWhen: (previous, current) => current is ApplyLoanActionState,
      buildWhen: (previous, current) => current is! ApplyLoanActionState,
      listener: (context, state) {
        if (state is ApplyLoanLoadingState) {
          setState(() {
            isLoading = false;
          });
        } else if (state is ApplyLoanErrorState) {
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
          setState(() {
            isLoading = false;
          });
        } else if (state is ApplyLoanLoadedState) {
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.error,
            backgroundColor: Colors.green,
          );
          Navigator.pop(context);
        } else if (state is ApplyLoanErrorState) {
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
        }
      },
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            top: 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: CircleAvatar(
                    radius: 15,
                    // backgroundImage: AssetImage(widget.image),
                    backgroundColor: Colors.white,
                  ),
                  title: Text(widget.selectedProvider),
                  subtitle: Text(widget.account),
                  trailing: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 25,
                    color: Colors.grey,
                  ),
                  contentPadding: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: Colors.black12),
                  ),
                ),
                const SizedBox(height: 30),

                // Phone Number
                const Text(
                  "Phone Number",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  readOnly: true,
                  decoration: const InputDecoration(
                    hintText: 'Enter phone number',
                    border: OutlineInputBorder(),
                  ),
                  validator:
                      (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Phone number is required'
                              : null,
                ),

                const SizedBox(height: 20),

                // Amount
                const Text(
                  "Amount",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: amountController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    hintText: 'Enter amount',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Amount is required';
                    }
                    final parsed = double.tryParse(value);
                    if (parsed == null || parsed <= 0) {
                      return 'Enter valid amount';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        isLoading = true;
                      });
                      applyLoan();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange_color,
                    foregroundColor: Colors.white,
                    fixedSize: const Size(double.maxFinite, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      isLoading
                          ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                          : const Text(
                            "Submit Loan Application",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
