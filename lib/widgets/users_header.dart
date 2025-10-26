import 'package:flutter/material.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class HeaderUser extends StatefulWidget {
  final String username;
  const HeaderUser({super.key, required this.username});

  @override
  State<HeaderUser> createState() => _HeaderUserState();
}

class _HeaderUserState extends State<HeaderUser> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: orange_color,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 24, right: 24, top: 80, bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome back",
                style: TextStyle(
                  color: blue_color,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
               Text(
                widget.username,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Image.asset(
            "assets/images/users.png",
            width: 65,
            height: 67,
          ),
        ],
      ),
    );
  }
}
