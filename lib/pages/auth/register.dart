import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_sinup_ui/bloc/auth/register/bloc/register_user_bloc.dart';
import 'package:login_sinup_ui/pages/auth/login_page.dart';
import 'package:login_sinup_ui/pages/auth/login_suc.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/compounds.dart';
import 'package:login_sinup_ui/widgets/detail.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';
import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:login_sinup_ui/widgets/input_fields.dart';
import 'package:top_snackbar/top_snackbar.dart';

// ignore: camel_case_types
class SingupPage_ extends StatefulWidget {
  final String entityId;
  final String customerCode;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String branchCode;
  final String middleName;
  final String nationalId;

  const SingupPage_(
    this.entityId,
    this.customerCode,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.branchCode,
    this.middleName,
    this.nationalId, {
    super.key,
  });

  @override
  State<SingupPage_> createState() => _SingupPage_State();
}

// ignore: camel_case_types
class _SingupPage_State extends State<SingupPage_> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController conpasswordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final RegisterUserBloc _registerUserBloc = RegisterUserBloc();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      firstNameController.text = widget.firstName;
      lastNameController.text = "${widget.middleName} ${widget.lastName} ";
      emailController.text = widget.email;
    });
  }

  void addUser() {
    final password = passwordController.text;
    final confirmPassword = conpasswordController.text;

    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{6,}$',
    );

    if (!passwordRegex.hasMatch(password)) {
      CustomTopSnackbar.show(
        context,
        "Password must be at least 6 characters, include a digit, uppercase letter, and special character.",
        leadingIcon: Icons.warning,
        backgroundColor: Colors.orange,
      );
      return;
    }
    if (password != confirmPassword) {
      CustomTopSnackbar.show(
        context,
        "Passwords do not match",
        leadingIcon: Icons.error,
        backgroundColor: Colors.red,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    _registerUserBloc.add(
      RegisterUsers(
        phoneNumber: widget.phone,
        email: emailController.text,
        entityId: widget.entityId,
        lastName: widget.lastName,
        nationalId: widget.nationalId,
        memberCode: widget.customerCode,
        password: passwordController.text,
        firstName: firstNameController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterUserBloc, RegisterUserState>(
      bloc: _registerUserBloc,
      listenWhen: (previous, current) => current is RegisterUserActionState,
      buildWhen: (previous, current) => current is! RegisterUserActionState,
      listener: (context, state) {
        if (state is RegisterUserRegisteredState) {
          setState(() {
            isLoading = false;
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) => LoginSuc(
                    "SignIn",
                    "Yey! Registration Successful",
                    "You will be moved to Login screen right now. Enjoy transacting with us!",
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
                                      'Creating user...',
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
      height: MediaQuery.of(context).size.height * 0.75, // fixed height
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          topLeft: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          // Scrollable form content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    "CREATE ACCOUNT",
                    style: TextStyle(
                      fontSize: 18,
                      color: blue_color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Please Enter your details below to register",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // First Name
                  FieldName('First Name'),
                  const SizedBox(height: 8),
                  TextName(
                    'First Name',
                    controller: firstNameController,
                    readOnly: true,
                  ),
                  const SizedBox(height: 16),

                  // Other Names
                  FieldName('Other Names'),
                  const SizedBox(height: 8),
                  TextName(
                    'Other Name',
                    controller: lastNameController,
                    readOnly: true,
                  ),
                  const SizedBox(height: 16),

                  // Email Address
                  FieldName('Email Address'),
                  const SizedBox(height: 8),
                  Email_phone(
                    'Enter your email address',
                    controller: emailController,
                  ),
                  const SizedBox(height: 16),

                  // Password
                  FieldName('Password'),
                  const SizedBox(height: 8),
                  password(
                    'Enter your password',
                    controller: passwordController,
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password
                  FieldName('Confirm Password'),
                  const SizedBox(height: 8),
                  password(
                    'Confirm your password',
                    controller: conpasswordController,
                  ),
                  const SizedBox(height: 24),

                  // Create Account Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addUser,
                      style: Elevated_Button_style,
                      child: MyButton('Create Account'),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Already have an account
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // Footer fixed at the bottom
          const FooterWidgets(),
        ],
      ),
    ),
  );
}
}