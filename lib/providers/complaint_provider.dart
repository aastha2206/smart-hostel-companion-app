import 'package:flutter/material.dart';
import '../services/fake_db.dart';

class ComplaintProvider with ChangeNotifier {

  // 🔹 Internal list
  final List<Map<String, dynamic>> _complaints = List.from(FakeDB.complaints);

  // 🔹 Get all complaints
  List<Map<String, dynamic>> get complaints => _complaints;

  // 🔹 Count of open complaints
  int get count =>
      _complaints.where((e) => e['status'] == 'open').length;

  // 🔹 Resolve complaint
  void resolve(String id) {
    final index = _complaints.indexWhere((e) => e['id'] == id);

    if (index != -1) {
      _complaints[index]['status'] = 'resolved';
      notifyListeners();
    }
  }
}