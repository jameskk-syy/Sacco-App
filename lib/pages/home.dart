import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/home/bloc/home_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:top_snackbar/top_snackbar.dart';

import '../widgets/action_button.dart';
import '../widgets/credit_card.dart';
import '../widgets/transaction_list.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, String> userData = {};
  final HomeBloc homeBloc = HomeBloc();
  bool isLoading = false;
  bool isErrorState = false;
  String saccoNames = "";

  @override
  void initState() {
    super.initState();
    getUserData();
    getSaccoName();
  }

  Future<String?> getSaccoName() async {
    try {
      String? saccoName = await secureStorage.read(key: "saccoName");

      setState(() {
        saccoNames = saccoName!;
      });
    } catch (e) {
      return null;
    }
    return null;
  }

  void getUserData() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
      homeBloc.add(
        HomeInitialEvent(phoneNumber: userData['phoneNumber'] ?? ''),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      listener: (context, state) {
        if (state is HomeErrorState) {
          CustomTopSnackbar.show(
            context,
            state.errorMessage,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
          setState(() {
            isLoading = false;
            isErrorState = true;
          });
        } else if (state is HomeLoadingsState) {
          setState(() {
            isLoading = true;
            isErrorState = false;
          });
        }
      },
      builder: (context, state) {
        if (state is HOmeLoadedSuccessfully) {
          if (isLoading) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() => isLoading = false);
              }
            });
          }

          return Scaffold(
            backgroundColor: orange_color,
            body: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  _buildHeader(),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 160),
                          color: Colors.white,
                          child: Column(
                            children: [
                              const SizedBox(height: 80),
                              const ActionButtons(),
                              const SizedBox(height: 10),
                              state.miniStatementResponse.entries.isEmpty
                                  ? const Center(
                                      child: Text(
                                        "No transaction data",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    )
                                  : TransactionList(
                                      state.miniStatementResponse,
                                      rightIcon: 'assets/images/layer1.png',
                                    ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 25,
                          right: 25,
                          child: CreditCard(
                            balance: state.accountBalanceResponse.balance,
                            userName: userData['phoneNumber'] ?? 'User',
                          ),
                        ),
                        if (isLoading)
                          Container(
                            // ignore: deprecated_member_use
                            color: Colors.black.withOpacity(0.3),
                            child: const Center(
                              child: SpinKitFadingCircle(
                                color: Colors.orange,
                                size: 50.0,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        if (state is HomeErrorState) {
          if (isLoading) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() => isLoading = false);
              }
            });
          }
        }

        return Scaffold(
          backgroundColor: orange_color,
          body: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 150),
                        color: Colors.white,
                        child: Column(
                          children: [
                            const SizedBox(height: 80),
                            const ActionButtons(),
                            const SizedBox(height: 0),
                            isErrorState
                                ? const Center(
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 20),
                                      child: Text(
                                        "Something went wrong",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  )
                                : TransactionList(null, rightIcon: ''),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 0,
                        left: 25,
                        right: 25,
                        child: CreditCard(balance: '', userName: ''),
                      ),
                      if (isLoading)
                        Container(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.3),
                          child: const Center(
                            child: SpinKitFadingCircle(
                              color: Colors.orange,
                              size: 50.0,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 65),
                child: Text(
                  saccoNames,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset('assets/images/users.png'),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // FIX
                    children: [
                      const Text(
                        "Welcome back!",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Text(
                        userData['name'] ?? 'User',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              "assets/images/noti.png",
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }
}
