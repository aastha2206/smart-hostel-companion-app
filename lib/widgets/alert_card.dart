import 'package:flutter/material.dart';

class AlertCard extends StatelessWidget {
  final String studentName;
  final String room;
  final String time;
  final VoidCallback onResolve;
  final Color iconColor;

  const AlertCard({
    super.key,
    required this.studentName,
    required this.room,
    required this.time,
    required this.onResolve,
    this.iconColor = Colors.red,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withValues(alpha: 0.2),
          child: Icon(Icons.warning_amber_rounded, color: iconColor),
        ),
        title: Text(
          studentName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Room: $room | Time: $time"),
        trailing: IconButton(
          icon: const Icon(Icons.check_circle, color: Colors.green),
          onPressed: onResolve,
        ),
      ),
    );
  }
}