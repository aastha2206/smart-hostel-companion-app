import 'package:flutter/material.dart';
import '../models/doctor_model.dart';

class DoctorProvider with ChangeNotifier {
  Doctor? _todayDoctor;

  final List<Appointment> _appointments = [
    Appointment(
      id: '1',
      studentName: 'Amit Patil',
      roomNumber: 'C-102',
      issue: 'Fever',
    ),
    Appointment(
      id: '2',
      studentName: 'Sneha Kulkarni',
      roomNumber: 'D-204',
      issue: 'Headache',
    ),
  ];

  Doctor? get todayDoctor => _todayDoctor;
  List<Appointment> get appointments => _appointments;

  void setDoctor(Doctor doctor) {
    _todayDoctor = doctor;
    notifyListeners();
  }

  void updateAppointmentStatus(String id, String newStatus) {
    final appt = _appointments.firstWhere((a) => a.id == id);
    appt.status = newStatus;
    notifyListeners();
  }
}