import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classico/screens/auth/warden_login_screen.dart';
import 'package:classico/screens/home_screen.dart'; // package import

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

    // Optional: show splash screen for a second
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return; // safety check in case widget is disposed

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => WardenHomeScreen()), // remove const
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => WardenLoginScreen()), // remove const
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