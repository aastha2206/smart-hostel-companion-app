import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classico/screens/home_screen.dart';

class WardenLoginScreen extends StatefulWidget {
  const WardenLoginScreen({super.key});

  @override
  State<WardenLoginScreen> createState() => _WardenLoginScreenState();
}

class _WardenLoginScreenState extends State<WardenLoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  void login() async {
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    // ✅ WARDEN LOGIN
    if (emailController.text.trim() == "warden@gmail.com" &&
        passwordController.text.trim() == "admin123") {

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('wardenLoggedIn', true);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WardenHomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Warden Credentials")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(Icons.admin_panel_settings, size: 70, color: Colors.blue),

            const SizedBox(height: 20),

            // ✅ Use regular TextStyle instead of GoogleFonts
            const Text(
              "Warden Login",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: 'Roboto', // optional: system font
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: login,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}