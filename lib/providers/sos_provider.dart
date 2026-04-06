import 'package:flutter/material.dart';

class SOSProvider with ChangeNotifier {

  // 🔥 SAMPLE DATA ADDED HERE
  final List<Map<String, dynamic>> _alerts = [
    {
      "studentName": "Rahul Sharma",
      "room": "A-101",
      "time": "2 mins ago",
      "status": "active"
    },
    {
      "studentName": "Priya Singh",
      "room": "B-203",
      "time": "5 mins ago",
      "status": "active"
    }
  ];

  List<Map<String, dynamic>> get activeAlerts =>
      _alerts.where((e) => e["status"] == "active").toList();

  // ➕ ADD NEW SOS
  void addSOS(String name, String room) {
    _alerts.add({
      "studentName": name,
      "room": room,
      "time": DateTime.now().toString(),
      "status": "active"
    });
    notifyListeners();
  }

  // ✅ RESOLVE SOS
  void resolveSOS(int index) {
    _alerts[index]["status"] = "resolved";
    notifyListeners();
  }
}