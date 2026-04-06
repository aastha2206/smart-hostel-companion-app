class SosAlert {
  final String id;
  final String studentName;
  final String roomNumber;
  final String message;
  String status; // Active, In Progress, Resolved
  final DateTime timestamp;

  SosAlert({
    required this.id,
    required this.studentName,
    required this.roomNumber,
    required this.message,
    required this.status,
    required this.timestamp,
  });
}