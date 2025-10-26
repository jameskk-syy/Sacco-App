import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_icon_snackbar/flutter_icon_snackbar.dart';
import 'package:login_sinup_ui/bloc/auth/register/bloc/register_user_bloc.dart';
import 'package:login_sinup_ui/pages/auth/register.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';
import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:top_snackbar/top_snackbar.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final RegisterUserBloc _registerUserBloc = RegisterUserBloc();
  bool isLoading = false;

  /// Check if user exists
  void checkUSer() {
    if (emailController.text.isEmpty) {
      IconSnackBar.show(
        context,
        snackBarType: SnackBarType.alert,
        label: "Phone number or email is required",
        backgroundColor: Colors.red,
        iconColor: Colors.white,
      );
      return;
    }
    setState(() {
      isLoading = true;
    });
    _registerUserBloc.add(
      CheckRegisteredUsers(phoneNumber: emailController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterUserBloc, RegisterUserState>(
      bloc: _registerUserBloc,
      buildWhen: (previous, current) => current is! RegisterUserActionState,
      listenWhen: (previous, current) => current is RegisterUserActionState,
      listener: (context, state) {
        if (state is RegisterUserSuccessState) {
          setState(() {
            isLoading = false;
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) => SingupPage_(
                    state.response.entity.entityId,
                    state.response.entity.customerCode,
                    state.response.entity.firstName,
                    state.response.entity.lastName,
                    state.response.entity.email,
                    state.response.entity.phone,
                    state.response.entity.branchCode,
                    state.response.entity.middleName,
                    state.response.entity.nationalId
                  ),
            ),
          );
        } else if (state is RegisterUserRegisteredStateError) {
          setState(() {
            isLoading = false;
          });
          CustomTopSnackbar.show(
            context,
            state.message,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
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
                    if (isLoading)
                      Container(
                        height: double.infinity,
                        width: double.infinity,
                        color: Colors.black.withAlpha((255 * 0.3).toInt()),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                          child: Container(
                            color: Colors.transparent,
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(
                                        (255 * 0.1).toInt(),
                                      ),
                                      blurRadius: 10,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Checking user...',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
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
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "CHECK USER",
                    style: TextStyle(
                      fontSize: 18,
                      color: blue_color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Please Enter your Email or Phone Number for  validation",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter your Email & Phone Number",
                      hintStyle: const TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: Colors.black54,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.black26),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: blue_color, width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue_color,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: isLoading ? null : checkUSer,
                      child: const Text(
                        "Check User",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        "Create an Account with us",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Expanded(
                        child: Divider(
                          color: Colors.black26,
                          thickness: 1,
                          endIndent: 8,
                        ),
                      ),
                      Icon(Icons.star, color: Colors.black26, size: 18),
                      Expanded(
                        child: Divider(
                          color: Colors.black26,
                          thickness: 1,
                          indent: 8,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // Fixed Footer (Does NOT scroll)
        //  
        const FooterWidgets(),
        ]
      ),
    ),
  );
}
}