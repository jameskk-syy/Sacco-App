import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class WithDrawSheet extends StatefulWidget {
  final String selectedProvider;
  final String account;
  final String image;
  final void Function(String phone, double amount) onSubmit;

  const WithDrawSheet({
    super.key,
    required this.selectedProvider,
    required this.account,
    required this.image,
    required this.onSubmit,
  });

  @override
  State<WithDrawSheet> createState() => _WithDrawSheetState();
}

class _WithDrawSheetState extends State<WithDrawSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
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
                contentPadding: const EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Colors.black12),
                ),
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
                if (parsed == null || parsed <= 0) return 'Enter valid amount';
                return null;
              },
            ),

            const SizedBox(height: 40),

            // Submit Button
            Container(
              margin: EdgeInsets.only(bottom: 10),

              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final phone = phoneController.text.trim();
                    final amount = double.parse(amountController.text.trim());
                    widget.onSubmit(phone, amount);
                    Navigator.pop(context);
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
                child: const Text(
                  "Confirm",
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
