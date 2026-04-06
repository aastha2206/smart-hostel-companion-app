import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'warden_login_screen.dart';

import 'package:classico/screens/home_screen.dart'; 
class WardenAuthCheck extends StatefulWidget {
  const WardenAuthCheck({super.key});

  @override
  State<WardenAuthCheck> createState() => _WardenAuthCheckState();
}

class _WardenAuthCheckState extends State<WardenAuthCheck> {

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('wardenLoggedIn') ?? false;

    await Future.delayed(const Duration(seconds: 1));

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WardenHomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WardenLoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}