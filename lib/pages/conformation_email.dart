import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/auth/verifyOtp/bloc/verify_otp_bloc.dart';
import 'package:login_sinup_ui/pages/new_password.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';
import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:pinput/pinput.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:top_snackbar/top_snackbar.dart';

class ConformationEmail extends StatefulWidget {
  const ConformationEmail(
    this.title,
    this.email_address,
    this.username, {
    super.key,
  });

  final String title;
  // ignore: non_constant_identifier_names
  final String email_address;
  final String username;

  @override
  State<ConformationEmail> createState() => _ConformationEmailState();
}

class _ConformationEmailState extends State<ConformationEmail>
    with CodeAutoFill {
  late final TextEditingController pinController;
  late final FocusNode focusNode;
  late final GlobalKey<FormState> formKey;
  final VerifyOtpBloc _verifyOtpBloc = VerifyOtpBloc();
  bool isLoading = false;

  final defaultPinTheme = PinTheme(
    width: 56,
    height: 56,
    textStyle: const TextStyle(
      fontSize: 22,
      color: Color.fromRGBO(30, 60, 87, 1),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.blue),
    ),
  );

  @override
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    pinController = TextEditingController();
    focusNode = FocusNode();
    listenForCode();
  }

  @override
  void dispose() {
    cancel();
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  void codeUpdated() {
    if (code != null && code!.isNotEmpty) {
      setState(() {
        pinController.text = code!;
      });
    }
  }

  void verifyOtp() {
    if (pinController.text.length < 4) return;
    _verifyOtpBloc.add(
      VerifyOtp(username: widget.username, otp: pinController.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: orange_color, // matches header
      body: BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
        bloc: _verifyOtpBloc,
        listenWhen: (previous, current) => current is VerifyOtpActionState,
        buildWhen: (previous, current) => current is! VerifyOtpActionState,
        listener: (context, state) {
          if (state is VerifyOtpSuccessState) {
            setState(() => isLoading = false);
            CustomTopSnackbar.show(
              context,
              "Otp verified successfully",
              leadingIcon: Icons.check_circle,
              backgroundColor: Colors.green,
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context2) =>
                    NewPassword(email_address: widget.email_address),
              ),
            );
          } else if (state is VerifyOtpErrorState) {
            setState(() => isLoading = false);
            CustomTopSnackbar.show(
              context,
              state.message,
              leadingIcon: Icons.error,
              backgroundColor: Colors.red,
            );
          } else if (state is VerifyOtpLoadingState) {
            setState(() => isLoading = true);
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              const HeaderWidgets(),
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.75,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Container(
                          width: double.infinity,
                          height: constraints.maxHeight,
                          decoration: BoxDecoration(
                            color: blue_color,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              Padding(
                                padding: const EdgeInsets.only(left: 12.0),
                                child: Text(
                                  "We’ve sent a 4 digit verification code to",
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.only(left:12.0),
                                child: Text(
                                  widget.email_address,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              // White container full height under text
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      // Scrollable content
                                      Expanded(
                                        child: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                               Text(
                                                "OTP VERIFICATION",
                                                textAlign: TextAlign.left,

                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: blue_color,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              const Text(
                                                "Please Enter Verification Code",
                                                textAlign: TextAlign.left,
                                              ),
                                              const SizedBox(height: 30),

                                              // OTP INPUT
                                              Form(
                                                key: formKey,
                                                child: Pinput(
                                                  controller: pinController,
                                                  focusNode: focusNode,
                                                  defaultPinTheme:
                                                      defaultPinTheme,
                                                  keyboardType:
                                                      TextInputType.number,
                                                  length: 4,
                                                  separatorBuilder: (index) =>
                                                      const SizedBox(width: 35),
                                                ),
                                              ),
                                              const SizedBox(height: 24),

                                              // BUTTON
                                              SizedBox(
                                                width: double.infinity,
                                                child: ElevatedButton(
                                                  onPressed: verifyOtp,
                                                  style: Elevated_Button_style,
                                                  child: isLoading
                                                      ? const SizedBox(
                                                          width: 20,
                                                          height: 20,
                                                          child:
                                                              CircularProgressIndicator(
                                                            color: Colors.white,
                                                            strokeWidth: 2,
                                                          ),
                                                        )
                                                      : const Text(
                                                          "Verify and Set New Password",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                              const SizedBox(height: 24),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // Footer pinned at the bottom
                                      const FooterWidgets(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
