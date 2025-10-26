import 'dart:async';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/pages/auth/login_page.dart';
import 'package:login_sinup_ui/pages/entity/entity2.dart';
import 'package:login_sinup_ui/pages/home.dart';
import 'package:login_sinup_ui/pages/auth/my_card.dart';
import 'package:login_sinup_ui/pages/profile.dart';
import 'package:login_sinup_ui/pages/scan.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class MainPage extends StatefulWidget {
  final int selectedIndex;

  const MainPage({super.key, this.selectedIndex = 0});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with WidgetsBindingObserver {
  late int currentIndex;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  Timer? _activityTimer;
  Timer? _logoutCountdownTimer;
  int _countdown = 30;
  String saccoName = "";

  final List<Widget> pages = [
    const SaccoEntitiesTwo(),
    const Home(),
    const ScanPage(),
    const MyCardPage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    currentIndex = widget.selectedIndex;
    getEntityId();
    _resetActivityTimer();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _activityTimer?.cancel();
    _logoutCountdownTimer?.cancel();
    super.dispose();
  }

  Future<String?> getEntityId() async {
    try {
      String? entityId = await secureStorage.read(key: "entityId");
      String? saccoName = await secureStorage.read(key: "saccoName");

      setState(() {
        saccoName =saccoName;
      });
      if (entityId != null) {
      } else {}
      return entityId;
    } catch (e) {
      return null;
    }
  }

  Future<void> _logoutUser() async {
    await secureStorage.delete(key: "entityId");

    _activityTimer?.cancel();
    _logoutCountdownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);

    if (mounted) {
      // setState(() {
      //   // ignore: use_full_hex_values_for_flutter_colors
      //   orange_color = const Color(0xfff332c2c);
      // });
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  }

  void _showLogoutDialog() {
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

    _countdown = 30;
    _logoutCountdownTimer?.cancel();

    final StreamController<int> countdownController = StreamController<int>();

    _logoutCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown <= 0) {
        timer.cancel();
        countdownController.close();
        _logoutUser();
      } else {
        _countdown--;
        countdownController.add(_countdown);
      }
    });

    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      width: MediaQuery.of(context).size.width * 1,
      buttonsBorderRadius: const BorderRadius.all(Radius.circular(10)),
      dismissOnTouchOutside: false,
      dismissOnBackKeyPress: false,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: 'Logout Confirmation',
      showCloseIcon: false,
      body: StreamBuilder<int>(
        initialData: _countdown,
        stream: countdownController.stream,
        builder: (context, snapshot) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Do you really want to logout?"),
              const SizedBox(height: 10),
              Text(
                "Auto logout in ${snapshot.data} seconds",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          );
        },
      ),
      btnCancelText: "Cancel",
      btnCancelOnPress: () {
        _logoutCountdownTimer?.cancel();
        countdownController.close();
        _resetActivityTimer();
      },
      btnOkText: "Logout",
      btnOkColor: orange_color,
      btnOkOnPress: () {
        _logoutCountdownTimer?.cancel();
        countdownController.close();
        _logoutUser();
      },
    ).show();
  }

  void _resetActivityTimer() {
    _activityTimer?.cancel();
    _activityTimer = Timer(const Duration(minutes: 2), () {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        _showLogoutDialog();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

    if (state == AppLifecycleState.resumed) {
      _resetActivityTimer();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _activityTimer?.cancel();
      _activityTimer = Timer(const Duration(minutes: 2), () {
        if (mounted && ModalRoute.of(context)?.isCurrent == true) {
          _showLogoutDialog();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        _showLogoutDialog();
        return false;
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) {
          _resetActivityTimer();
        },
        child: Scaffold(
          body: pages[currentIndex],
          bottomNavigationBar: BottomAppBar(
            color: const Color(0xFFF5F6F9),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                tabItem('assets/images/saccos.png', "Saccos", 0),
                tabItem('assets/images/home.png', "Home", 1),
                // FloatingActionButton(
                //   onPressed: () {
                //     _resetActivityTimer(); // reset when FAB tapped
                //     onTabTapped(2);
                //   },
                //   backgroundColor: orange_color,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(30),
                //   ),
                //   child: const Icon(
                //     Icons.account_balance_wallet,
                //     color: Colors.white,
                //   ),
                // ),
                tabItem('assets/images/loan.png', "My Loans", 3),
                tabItem('assets/images/profile.png', "Profile", 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tabItem(String imagePath, String label, int index) {
    bool isSelected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          _resetActivityTimer(); // reset when tab tapped
          onTabTapped(index);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the icon as it is — no border, no tint
            SizedBox(
              height: 28,
              width: 28,
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain, // maintains original aspect ratio
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                overflow: TextOverflow.ellipsis,
                color: isSelected ? orange_color : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onTabTapped(int index) async {
    _resetActivityTimer(); // also reset on navigation

    String? entityId = await secureStorage.read(key: "entityId");
    if (entityId == null && index != 0) {
      AwesomeDialog(
        // ignore: use_build_context_synchronously
        context: context,
        dialogType: DialogType.warning,
        // ignore: use_build_context_synchronously
        width: MediaQuery.of(context).size.width * 1,
        buttonsBorderRadius: const BorderRadius.all(Radius.circular(10)),
        dismissOnTouchOutside: false,
        dismissOnBackKeyPress: false,
        headerAnimationLoop: false,
        animType: AnimType.bottomSlide,
        title: 'Action Required',
        desc: 'Please select a sacco to continue.',
        showCloseIcon: true,
        btnOkText: "Continue",
        btnOkColor: orange_color,
        btnOkOnPress: () {
          _resetActivityTimer();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const MainPage(selectedIndex: 0),
            ),
          );
        },
      ).show();
    } else {
      setState(() {
        currentIndex = index;
      });
    }
  }
}
