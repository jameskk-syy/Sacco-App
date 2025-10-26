import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/auth/resetpassword/bloc/reset_password_bloc.dart';
import 'package:login_sinup_ui/pages/conformation_email.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/input_fields.dart';
import 'package:top_snackbar/top_snackbar.dart';

import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final ResetPasswordBloc _resetPasswordBloc = ResetPasswordBloc();
  bool isLoading = false;

  void sendResetOtp() {
    if (emailController.text.isEmpty) {
      CustomTopSnackbar.show(
        context,
        "Email address is required",
        leadingIcon: Icons.error,
        backgroundColor: Colors.red,
      );
      return;
    }
    _resetPasswordBloc.add(
      ResetPasswordSendOtp(emailAddress: emailController.text),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        bloc: _resetPasswordBloc,
        listenWhen: (previous, current) => current is ResetPasswordActionState,
        buildWhen: (previous, current) => current is! ResetPasswordActionState,
        listener: (context, state) {
          if (state is ReserPasswordLoadingState) {
            setState(() {
              isLoading = true;
            });
          } else if (state is ResetPasswordSuccessState) {
            CustomTopSnackbar.show(
              context,
              "Otp sent successfully",
              leadingIcon: Icons.check_circle,
              backgroundColor: Colors.green,
            );
            setState(() {
              isLoading = false;
            });
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) => ConformationEmail(
                      'Verify and Set New Password',
                      emailController.text.toString(),
                      state.resetPasswordResponse.entity!.username.toString(),
                    ),
              ),
            );
          } else if (state is ResetPasswordErrorState) {
            CustomTopSnackbar.show(
              context,
              state.error,
              leadingIcon: Icons.error,
              backgroundColor: Colors.red,
            );
            setState(() {
              isLoading = false;
            });
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: orange_color,
            body: Column(
              children: [
                const HeaderWidgets(),
                Expanded(child: 
                Stack(children: [
                  buildLoginBottomSheetSignUp(isLoading: isLoading),
                ])),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildLoginBottomSheetSignUp({required bool isLoading}) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        // Fixed height at 75% of screen
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(40),
            topLeft: Radius.circular(40),
          ),
        ),
        child: Column(
          children: [
            // Scrollable Content inside the fixed container
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      "REQUEST VERIFICATION CODE",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 18,
                        color: blue_color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Please enter your Email Address and we'll send you OTP for verification",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Email_phone(
                      'Enter your Email Address',
                      controller: emailController,
                    ),
                    const SizedBox(height: 24),
                    // Send Verification Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : sendResetOtp,
                        style: Elevated_Button_style.copyWith(
                          backgroundColor: WidgetStateProperty.all(blue_color),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                        child:
                            isLoading
                                ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Text(
                                  "Send Verification Code",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            const FooterWidgets(),
          ],
        ),
      ),
    );
  }
}
