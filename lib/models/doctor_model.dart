class Doctor {
  final String name;
  final String specialization;
  final String visitingTime;
  final String date;

  Doctor({
    required this.name,
    required this.specialization,
    required this.visitingTime,
    required this.date,
  });
}

class Appointment {
  final String id;
  final String studentName;
  final String roomNumber;
  final String issue;
  String status;

  Appointment({
    required this.id,
    required this.studentName,
    required this.roomNumber,
    required this.issue,
    this.status = 'Pending',
  });
}