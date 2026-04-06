class LeaveRequest {
  final String id;
  final String studentName;
  final String reason;
  final DateTime fromDate;
  final DateTime toDate;
  final String status;

  LeaveRequest({
    required this.id,
    required this.studentName,
    required this.reason,
    required this.fromDate,
    required this.toDate,
    required this.status,
  });

  factory LeaveRequest.fromMap(Map<String, dynamic> data, String id) {
    return LeaveRequest(
      id: id,
      studentName: data['studentName'],
      reason: data['reason'],
      fromDate: DateTime.parse(data['fromDate']),
      toDate: DateTime.parse(data['toDate']),
      status: data['status'],
    );
  }
}