class Complaint {
  final String id;
  final String title;
  final String description;
  final String studentName;
  final String status;

  Complaint({
    required this.id,
    required this.title,
    required this.description,
    required this.studentName,
    required this.status,
  });

  factory Complaint.fromMap(Map<String, dynamic> data, String id) {
    return Complaint(
      id: id,
      title: data['title'],
      description: data['description'],
      studentName: data['studentName'],
      status: data['status'],
    );
  }
}