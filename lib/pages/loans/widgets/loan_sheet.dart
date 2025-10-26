import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class LoanSheetPay extends StatefulWidget {
  final String selectedProvider;
  final String account;
  final String image;
  final String amount;
  final void Function(String phone, double amount, String repaymentMethods)
  onSubmit;

  const LoanSheetPay({
    super.key,
    required this.selectedProvider,
    required this.account,
    required this.image,
    required this.amount,
    required this.onSubmit,
  });

  @override
  State<LoanSheetPay> createState() => _LoanSheetPayState();
}

class _LoanSheetPayState extends State<LoanSheetPay> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  bool isFullPayment = false;
  bool isPartialPayment = false;

  @override
  void initState() {
    super.initState();
    phoneController.text = widget.account;
  }

  @override
  Widget build(BuildContext context) {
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
            Container(
              decoration: BoxDecoration(
                color: Colors.black, // Background color of the ListTile
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ListTile(
                // Uncomment if you want to show the avatar
                // leading: CircleAvatar(
                //   radius: 15,
                //   backgroundImage: AssetImage(widget.image),
                //   backgroundColor: Colors.white,
                // ),
                title: Text(
                  widget.selectedProvider,
                  style: TextStyle(
                    color: blue_color,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                subtitle: Text(
                  widget.account,
                  style: TextStyle(
                    color: yellow_color,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Icon(
                  Icons.keyboard_arrow_down,
                  size: 35,
                  color: yellow_color,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ), // Adjust padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Colors.black12),
                ),
                tileColor: Colors.white, // Optional: direct ListTile background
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
              decoration: InputDecoration(
                hintText: 'Enter phone number',
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: blue_color,
                    width: 1.5,
                  ), // Default border color
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: blue_color,
                    width: 2.0,
                  ), // Border color when focused
                ),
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
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              readOnly: isFullPayment,
              decoration: InputDecoration(
                hintText: 'Enter amount',
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: blue_color,
                    width: 1.5,
                  ), // Default border color
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: blue_color,
                    width: 2.0,
                  ), // Border color when focused
                ),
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

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: isFullPayment,
                      onChanged: (val) {
                        setState(() {
                          isFullPayment = val ?? false;
                          isPartialPayment = !isFullPayment;
                          if (isFullPayment) {
                            final parsedAmount =
                                double.tryParse(widget.amount) ?? 0;
                            amountController.text =
                                parsedAmount.abs().toString();
                          } else {
                            amountController.clear();
                          }
                        });
                      },
                      side: BorderSide(
                        color: blue_color, // Change to your preferred color
                        width: 2, // Optional: thickness of the border
                      ),
                      activeColor:
                          blue_color, // Checkbox fill color when checked
                      checkColor: Colors.white, 
                    ),
                    const Text("Full Amount"),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      value: isPartialPayment,
                      onChanged: (val) {
                        setState(() {
                          isPartialPayment = val ?? false;
                          isFullPayment = !isPartialPayment;
                          if (isFullPayment) {
                            amountController.text = widget.amount;
                          } else {
                            amountController.clear();
                          }
                        });
                      },
                      side: BorderSide(
                        color: blue_color, // Change to your preferred color
                        width: 2, // Optional: thickness of the border
                      ),
                      activeColor:
                          blue_color, // Checkbox fill color when checked
                      checkColor: Colors.white, // Tick color
                    ),

                    const Text("Partial Amount"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Submit Button
            Container(
              margin: EdgeInsets.only(bottom: 10),

              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final phone = phoneController.text.trim();
                    final amount = double.parse(amountController.text.trim());
                    widget.onSubmit(phone, amount, widget.selectedProvider);
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue_color,
                  foregroundColor: Colors.white,
                  fixedSize: const Size(double.maxFinite, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Top Up",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
