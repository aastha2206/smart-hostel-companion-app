import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/sos_provider.dart';
import 'providers/leave_provider.dart';
import 'providers/complaint_provider.dart';
import 'providers/doctor_provider.dart';
import 'providers/housekeeping_provider.dart';

// Screens
import 'package:classico/screens/auth/warden_auth_check.dart'; // import WardenAuthCheck
import 'package:classico/screens/auth/warden_login_screen.dart';
import 'package:classico/screens/home_screen.dart'; // remove duplicate relative import

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SOSProvider()),
        ChangeNotifierProvider(create: (_) => LeaveProvider()),
        ChangeNotifierProvider(create: (_) => ComplaintProvider()),
        ChangeNotifierProvider(create: (_) => DoctorProvider()),
        ChangeNotifierProvider(create: (_) => HousekeepingProvider()),
      ],
      child: MaterialApp( // remove const
        debugShowCheckedModeBanner: false,
        home: WardenAuthCheck(), // remove const
      ),
    );
  }
}