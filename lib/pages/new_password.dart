import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/auth/resetpassword/bloc/reset_password_bloc.dart';
import 'package:login_sinup_ui/pages/auth/login_suc.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/compounds.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';
import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:login_sinup_ui/widgets/input_fields.dart';
import 'package:top_snackbar/top_snackbar.dart';

class NewPassword extends StatefulWidget {
  // ignore: non_constant_identifier_names
  const NewPassword({super.key, required this.email_address});
  // ignore: non_constant_identifier_names
  final String email_address;
  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordController2 = TextEditingController();

  final ResetPasswordBloc _resetPasswordBloc = ResetPasswordBloc();
  bool isLoading = false;

  void sendResetPassword() {
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{6,}$',
    );
    if (passwordController.text.isEmpty ||
        passwordController2.text.isEmpty ||
        widget.email_address.toString().isEmpty) {
      CustomTopSnackbar.show(
        context,
        "Both  passwords  are  required",
        leadingIcon: Icons.error,
        backgroundColor: Colors.red,
      );
      return;
    } else if (passwordController.text != passwordController2.text) {
      CustomTopSnackbar.show(
        context,
        "Passwords do not match",
        leadingIcon: Icons.error,
        backgroundColor: Colors.red,
      );
      return;
    } else if (!passwordRegex.hasMatch(passwordController.text)) {
      CustomTopSnackbar.show(
        context,
        "Password must be at least 6 characters, a digit, uppercase letter, special character.",
        leadingIcon: Icons.warning,
        backgroundColor: Colors.orange,
      );
      return;
    }
    _resetPasswordBloc.add(
      ResetPasswordForUser(
        confirmPassword: passwordController2.text,
        emailAddress: widget.email_address,
        password: passwordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        bloc: _resetPasswordBloc,
        listener: (context, state) {
          if (state is ReserPasswordLoadingState) {
            setState(() {
              isLoading = true;
            });
          } else if (state is ResetPasswordSuccessState2) {
            CustomTopSnackbar.show(
              context,
              "Password reset was  successful",
              leadingIcon: Icons.error,
              backgroundColor: Colors.green,
            );
            setState(() {
              isLoading = false;
            });
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) => const LoginSuc(
                      'reset',
                      'Reset Password Successfull',
                      'You will be moved to Login screen right now.',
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
                Expanded(
                  child: Stack(
                    children: [
                      buildLoginBottomSheetSignUp(isLoading: isLoading),
                    ],
                  ),
                ),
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
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      "SET PASSWORD",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 18,
                        color: blue_color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Please Set Complex Passwords to protect",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 30),
                    const SizedBox(height: 10),
                    password(
                      'Enter your password',
                      controller: passwordController,
                    ),
                    const SizedBox(height: 10),
                    const SizedBox(height: 10),
                    password(
                      'Confirm your password',
                      controller: passwordController2,
                    ),

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          sendResetPassword();
                        },
                        style: Elevated_Button_style,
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
                                : MyButton("Set New Password"),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Fixed Footer (Does NOT scroll)
            const FooterWidgets(),
          ],
        ),
      ),
    );
  }
}
