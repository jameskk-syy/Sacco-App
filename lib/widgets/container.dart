import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/bloc/auth/login/bloc/logins_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/auth/login_otp.dart';
import 'package:login_sinup_ui/pages/auth/reset_password.dart';
import 'package:login_sinup_ui/pages/auth/singup_page.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/compounds.dart';
import 'package:login_sinup_ui/widgets/input_fields.dart';
import 'package:login_sinup_ui/widgets/header_widget.dart';
import 'package:login_sinup_ui/widgets/footer_widget.dart';
import 'package:top_snackbar/top_snackbar.dart';

class ContainerUi extends StatefulWidget {
  const ContainerUi(this.title, this.description, {super.key});
  final String title, description;
  @override
  State<ContainerUi> createState() => _ContainerUiState();
}

class _ContainerUiState extends State<ContainerUi> {
  final LoginsBloc loginsBloc = LoginsBloc();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  bool isChecked = false;
  bool isLoading = false;
  bool hasRememberedEmail = false;
  String greetings = "Good morning";
  String username = "";
  String firstNames = "";
  String initials = "";
  Map<String, String> userData = {};
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    checkRememberMe();
    getUserData();
    
  }
  void getUserData() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
       username = userData['phoneNumber'] ?? '';
    }
  }
  Future<void> checkRememberMe() async {
    String? savedEmail = await secureStorage.read(key: "rememberedEmail");
    String? savedChecked = await secureStorage.read(key: "rememberMeChecked");
    if (savedChecked == "true") {
      setState(() => isChecked = true);
    }
    if (savedEmail != null && savedEmail.isNotEmpty && savedChecked == "true") {
      setState(() {
        hasRememberedEmail = true;
      });
    }
  }

  void loginButtonClicked() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      CustomTopSnackbar.show(
        context,
        'Email and Password cannot be empty',
        leadingIcon: Icons.error,
        backgroundColor: Colors.red,
      );
      return;
    }
    setState(() => isLoading = true);
    loginsBloc.add(
      LoginButtonClickEvent(
        username: emailController.text,
        password: passwordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
        return false;
      },
      child: Scaffold(
        backgroundColor: orange_color,
        body: Column(
          children: [
            const HeaderWidgets(),
            Expanded(
              child: BlocConsumer<LoginsBloc, LoginsState>(
                bloc: loginsBloc,
                buildWhen:
                    (previous, current) =>
                        current is! LoginsActionState &&
                        current is! LoginErrorState &&
                        current is! LoginWrongCredentialsState,
                listenWhen:
                    (previous, current) =>
                        current is LoginsActionState ||
                        current is LoginErrorState ||
                        current is LoginWrongCredentialsState,
                listener: (context, state) async {
                  if (state is LoginSuccessful) {
                    setState(() => isLoading = false);
                    if (isChecked) {
                      await secureStorage.write(
                        key: "rememberedEmail",
                        value: emailController.text,
                      );
                      await secureStorage.write(
                        key: "rememberMeChecked",
                        value: "true",
                      );
                    } else {
                      await secureStorage.delete(key: "rememberedEmail");
                      await secureStorage.write(
                        key: "rememberMeChecked",
                        value: "false",
                      );
                    }
                    Navigator.pushReplacement(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(builder: (context2) => LoginOtpPage(state.email,state.username)),
                    );
                  } else if (state is LoginErrorState ||
                      state is LoginWrongCredentialsState) {
                    setState(() => isLoading = false);
                    final errorMessage =
                        (state is LoginErrorState)
                            ? state.error
                            : (state as LoginWrongCredentialsState).error;
                    CustomTopSnackbar.show(
                      context,
                      errorMessage,
                      leadingIcon: Icons.error,
                      backgroundColor: Colors.red,
                    );
                  }
                },
                builder: (context, state) {
                  return buildLoginBottomSheet(isLoading: isLoading);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLoginBottomSheet({required bool isLoading}) {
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
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 18,
                      color: blue_color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Please Enter your Email or Phone Number to Login",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "National ID Number",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Email_phone('Enter your national ID', controller: emailController),
                  const SizedBox(height: 16),
                  Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  password(
                    'Enter your password',
                    controller: passwordController,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: isChecked,
                            activeColor: Colors.red,
                            onChanged:
                                (val) =>
                                    setState(() => isChecked = val ?? false),
                          ),
                          Text(
                            "Remember me",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                                  isChecked
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                              color:
                                  isChecked ? Colors.black : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ResetPassword(),
                            ),
                          );
                        },
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: loginButtonClicked,
                      style: Elevated_Button_style,
                      child: MyButton('Sign in'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text("Don't have an account?"),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SingupPage(),
                            ),
                          );
                        },
                        child: Text(
                          ' Sign Up',
                          style: TextStyle(color: red_color, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const FooterWidgets(),
                ],
              ),
            ),
            if (isLoading)
              Positioned.fill(
                child: Container(
                  color: Colors.black45,
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
