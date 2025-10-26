import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/bloc/entities/bloc/entities_bloc.dart';
import 'package:login_sinup_ui/core/constants/theme.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/pages/dashboard.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:login_sinup_ui/widgets/users_header.dart';
import 'package:top_snackbar/top_snackbar.dart';

class SaccoEntitiesTwo extends StatefulWidget {
  const SaccoEntitiesTwo({super.key});

  @override
  State<SaccoEntitiesTwo> createState() => _SaccoEntitiesTwoState();
}

class _SaccoEntitiesTwoState extends State<SaccoEntitiesTwo> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final EntitiesBloc _entitiesBloc = EntitiesBloc();
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  String selectedProvider = '';
  bool isSelected = false;
  String username = "";
  Map<String, String> userData = {};

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userData = await UserData.getUserData();
    String firstName = userData['firstName'] ?? '';
    String lastName = userData['lastName'] ?? '';
    setState(() {
      username = "$firstName  $lastName";
    });
    if (userData.isNotEmpty) {
      _entitiesBloc.add(
        EntitiesSaccoEvent(phoneNumber: userData['phoneNumber'] ?? ''),
      );
    }
  }

  // Helper to save color and logo
  Future<void> saveSaccoThemeData(
    String color,
    String logo,
    String saccoName,
  ) async {
    await secureStorage.write(key: "customSidebarBg", value: color);
    await secureStorage.write(key: "saccoLogo", value: logo);
    await secureStorage.write(key: "saccoName", value: saccoName);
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
            setState(() {});
          } else if (state is EntitiesErrorState) {
            setState(() {});
            CustomTopSnackbar.show(
              context,
              state.message,
              leadingIcon: Icons.error,
              backgroundColor: Colors.red,
            );
          } else {
            setState(() {});
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: orange_color,
            body: Column(
              children: [
                HeaderUser(username: username),
                Expanded(
                  child: Stack(
                    children: [
                      Align(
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
                              Expanded(
                                child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 20,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 10),
                                      Text(
                                        "SELECT SACCO",
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: blue_color,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "Please select a SACCO from the list to continue transacting with us",
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 30),

                                      if (state is EntitiesLoadesState)
                                        Builder(
                                          builder: (context) {
                                            final entities =
                                                state.entitiesResponse.entity ??
                                                [];

                                            // Auto navigate if only one entity
                                            if (entities.length == 1) {
                                              final sacco = entities.first;

                                              // Update theme colors dynamically
                                              if (sacco.customTitlebarBg !=
                                                  null) {
                                                orange_color = parseColor(
                                                  sacco.customSidebarBg!,
                                                );
                                                icon_color = parseColor(
                                                  sacco.customSidebarBg!,
                                                );
                                              }

                                              // Save data
                                              secureStorage.write(
                                                key: "entityId",
                                                value: sacco.entityId,
                                              );
                                              secureStorage.write(
                                                key: "saccoName",
                                                value: sacco.entityName,
                                              );

                                              // Save color and logo
                                              saveSaccoThemeData(
                                                sacco.customSidebarBg ?? "",
                                                sacco.saccoImage ?? "",
                                                sacco.entityName ?? "",
                                              );

                                              WidgetsBinding.instance
                                                  .addPostFrameCallback((_) {
                                                    Navigator.pushReplacement(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const MainPage(
                                                                  selectedIndex:
                                                                      1,
                                                                ),
                                                      ),
                                                    );
                                                  });
                                            }

                                            // Multiple SACCOs selection
                                            return Container(
                                              color: whiteColor,
                                              width: double.infinity,
                                              height: 300,
                                              child: ListView.builder(
                                                itemCount: entities.length,
                                                itemBuilder: (context, index) {
                                                  final sacco = entities[index];
                                                  return Card(
                                                    child: PaymentProvider(
                                                      image:
                                                          sacco.saccoImage ??
                                                          "",
                                                      name:
                                                          sacco.entityName ??
                                                          "",
                                                      account:
                                                          sacco.entityId ?? "",
                                                      isSelected:
                                                          selectedProvider ==
                                                          sacco.entityName,
                                                      onChanged: (value) async {
                                                        if (value == true) {
                                                          setState(() {
                                                            selectedProvider =
                                                                sacco
                                                                    .entityName!;
                                                            isSelected = true;
                                                          });

                                                          if (sacco
                                                                  .customTitlebarBg !=
                                                              null) {
                                                            orange_color =
                                                                parseColor(
                                                                  sacco
                                                                      .customSidebarBg!,
                                                                );
                                                            icon_color = parseColor(
                                                              sacco
                                                                  .customSidebarBg!,
                                                            );
                                                          }

                                                          await secureStorage
                                                              .write(
                                                                key: "entityId",
                                                                value:
                                                                    sacco
                                                                        .entityId,
                                                              );
                                                          await secureStorage.write(
                                                            key: "saccoName",
                                                            value:
                                                                sacco
                                                                    .entityName,
                                                          );

                                                          // Save color and logo
                                                          saveSaccoThemeData(
                                                            sacco.customSidebarBg ??
                                                                "",
                                                            sacco.saccoImage ??
                                                                "",
                                                            sacco.entityName ??
                                                                "",
                                                          );

                                                          Navigator.pushReplacement(
                                                            // ignore: use_build_context_synchronously
                                                            context,
                                                            MaterialPageRoute(
                                                              builder:
                                                                  (
                                                                    context,
                                                                  ) => const MainPage(
                                                                    selectedIndex:
                                                                        1,
                                                                  ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                      const SizedBox(height: 32),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (state is EntitiesLoadingState)
                        Container(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.3),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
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
          decoration: BoxDecoration(
            color: orange_color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: orange_color),
          ),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              backgroundImage: _buildImageProvider(image),
            ),
            title: Text(
              name,
              style: const TextStyle(fontSize: 14, color: Colors.white),
            ),
            trailing: Transform.scale(
              scale: 1.5,
              child: Radio.adaptive(
                value: true,
                groupValue: isSelected,
                onChanged: onChanged,
                activeColor: Colors.white,
                fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return Colors.white;
                }),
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
