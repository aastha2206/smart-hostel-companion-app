import 'package:flutter/material.dart';

class HousekeepingProvider with ChangeNotifier {

  final List<Map<String, dynamic>> _feedbacks = [
    {
      "student": "Rahul Sharma",
      "room": "A-101",
      "rating": 4,
      "comment": "Good cleaning but can improve",
      "date": "Today"
    },
    {
      "student": "Priya Singh",
      "room": "B-203",
      "rating": 5,
      "comment": "Excellent service",
      "date": "Yesterday"
    },
  ];

  List<Map<String, dynamic>> get feedbacks => _feedbacks;

  void addFeedback(Map<String, dynamic> data) {
    _feedbacks.add(data);
    notifyListeners();
  }
}