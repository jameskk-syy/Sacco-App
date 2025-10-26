import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/bloc/entities/bloc/entities_bloc.dart';
import 'package:login_sinup_ui/core/constants/theme.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/compounds.dart';
import 'dart:convert';
import 'package:top_snackbar/top_snackbar.dart';

class SaccoEntities extends StatefulWidget {
  const SaccoEntities({super.key});

  @override
  State<SaccoEntities> createState() => _SaccoEntitiesState();
}

class _SaccoEntitiesState extends State<SaccoEntities> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final EntitiesBloc _entitiesBloc = EntitiesBloc();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  String selectedProvider = '';
  bool isSelected = false;
  Map<String, String> userData = {};

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
      _entitiesBloc.add(
        EntitiesSaccoEvent(phoneNumber: userData['phoneNumber'] ?? ''),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<EntitiesBloc, EntitiesState>(
        bloc: _entitiesBloc,
        listenWhen: (previous, current) => current is EntitiesActionState,
        buildWhen: (previous, current) => current is! EntitiesActionState,
        listener: (context, state) {
          if (state is EntitiesLoadingState) {
            setState(() {
            });
          } else if (state is EntitiesErrorState) {
            setState(() {
            });
            CustomTopSnackbar.show(
              context,
              state.message,
              leadingIcon: Icons.error,
              backgroundColor: Colors.red,
            );
          } else {
            setState(() {
            });
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(40),
                      topLeft: Radius.circular(40),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 70,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/reset_password.png',
                          width: 248,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 24),

                        Textwidget1(
                          'Please select a sacco from the list to continue transacting with us',
                        ),
                        const SizedBox(height: 24),

                        if (state is EntitiesLoadesState)
                          Container(
                            color: whiteColor,
                            width: double.infinity,
                            height: 300,
                            child: ListView.builder(
                              itemCount:
                                  state.entitiesResponse.entity?.length ?? 0,
                              itemBuilder: (context, index) {
                                final sacco =
                                    state.entitiesResponse.entity?[index];
                                return Card(
                                  child: PaymentProvider(
                                    image: sacco?.saccoImage ?? "",
                                    name: sacco?.entityName ?? "",
                                    account: sacco?.entityId ?? "",
                                    isSelected:
                                        selectedProvider == sacco?.entityName,
                                    onChanged: (value) async {
                                      if (value == true) {
                                        setState(() {
                                          selectedProvider = sacco!.entityName!;
                                          isSelected = true;
                                        });
                                        if (sacco?.customTitlebarBg != null) {
                                          orange_color = parseColor(
                                            sacco!.customSidebarBg!,
                                          );
                                          icon_color = parseColor(
                                            sacco.customSidebarBg!,
                                          );
                                        }
                                        await secureStorage.write(
                                          key: "entityId",
                                          value: sacco?.entityId,
                                        );
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (isSelected) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const MainPage(),
                                  ),
                                );
                              } else {
                                CustomTopSnackbar.show(
                                  context,
                                  "Select a sacco to continue",
                                  leadingIcon: Icons.error,
                                  backgroundColor: Colors.red,
                                );
                              }
                            },
                            style: Elevated_Button_style,
                            child: MyButton('Continue'),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),

              // 🔽 Loading overlay
              if (state is EntitiesLoadingState)
                Container(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }
}

class PaymentProvider extends StatelessWidget {
  const PaymentProvider({
    super.key,
    required this.image,
    required this.name,
    required this.account,
    required this.isSelected,
    required this.onChanged,
  });

  final String image;
  final String name;
  final String account;
  final bool isSelected;
  final ValueChanged<bool?> onChanged;

  ImageProvider _buildImageProvider(String image) {
    if (image.startsWith('data:image')) {
      final base64Str = image.split(',').last;
      return MemoryImage(base64Decode(base64Str));
    } else if (image.startsWith('http') || image.startsWith('https')) {
      return NetworkImage(image);
    } else {
      return const AssetImage('assets/images/default_avatar.png');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: const Color(0xFFF5F6F9),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              backgroundImage: _buildImageProvider(image),
            ),
            title: Text(name, style: TextStyle(
              fontSize: 14
            ),),
            trailing: Transform.scale(
              scale: 1.5,
              child: Radio.adaptive(
                value: true,
                groupValue: isSelected,
                onChanged: onChanged,
                activeColor: const Color.fromARGB(255, 16, 80, 98),
              ),
            ),
            contentPadding: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Colors.black12),
            ),
          ),
        ),
      ],
    );
  }
}
