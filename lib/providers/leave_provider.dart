import 'package:flutter/material.dart';
import '../services/local_db.dart';

class LeaveProvider with ChangeNotifier {
  // 🔹 ALL REQUESTS
  List<Map<String, dynamic>> get requests => LocalDB.leaveRequests;

  // 🔹 COUNT FOR DASHBOARD
  int get count =>
      requests.where((e) => e['status'] == 'pending').length;

  // ✅ APPROVE
  void approve(String id) {
    final req = requests.firstWhere((e) => e['id'] == id);
    req['status'] = 'approved';
    notifyListeners();
  }

  // ❌ REJECT
  void reject(String id) {
    final req = requests.firstWhere((e) => e['id'] == id);
    req['status'] = 'rejected';
    notifyListeners();
  }
}