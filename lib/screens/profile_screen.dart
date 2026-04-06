import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:classico/screens/auth/warden_login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('wardenLoggedIn', false);

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WardenLoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),

            const SizedBox(height: 10),

            const Text(
              "Mr. Sharma",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Text("Hostel Warden"),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.email),
              title: const Text("warden@gmail.com"),
            ),

            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("+91 9876543210"),
            ),

            const Spacer(),

            ElevatedButton.icon(
              onPressed: () => logout(context),
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            )
          ],
        ),
      ),
    );
  }
}