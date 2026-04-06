import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/sos_alert.dart';
import '../models/leave_request.dart';
import '../models/complaint.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Generic stream builder for any Firestore collection
  Stream<List<T>> _collectionStream<T>(
    String path,
    T Function(Map<String, dynamic>, String) fromMap, {
    Query<Map<String, dynamic>>? query,
  }) {
    final collectionQuery = query ?? _db.collection(path);
    return collectionQuery.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => fromMap(doc.data(), doc.id)).toList());
  }

  // 🔴 SOS ALERTS
  Stream<List<SOSAlert>> getSOSAlerts() =>
      _collectionStream('sos', SOSAlert.fromMap);

  // 🟡 LEAVE REQUESTS
  Stream<List<LeaveRequest>> getLeaveRequests() =>
      _collectionStream('leave_requests', LeaveRequest.fromMap);

  Future<void> updateLeaveStatus(String id, String status) async {
    try {
      await _db.collection('leave_requests').doc(id).update({'status': status});
    } catch (e) {
      throw Exception('Failed to update leave status: $e');
    }
  }

  // 🔵 COMPLAINTS
  Stream<List<Complaint>> getComplaints() =>
      _collectionStream('complaints', Complaint.fromMap);

  Future<void> updateComplaintStatus(String id, String status) async {
    try {
      await _db.collection('complaints').doc(id).update({'status': status});
    } catch (e) {
      throw Exception('Failed to update complaint status: $e');
    }
  }

  // Example: filtered complaints (only "open")
  Stream<List<Complaint>> getOpenComplaints() =>
      _collectionStream('complaints', Complaint.fromMap,
          query: _db.collection('complaints').where('status', isEqualTo: 'open'));

  // Example: filtered leave requests (only "pending")
  Stream<List<LeaveRequest>> getPendingLeaveRequests() =>
      _collectionStream('leave_requests', LeaveRequest.fromMap,
          query: _db.collection('leave_requests').where('status', isEqualTo: 'pending'));
}