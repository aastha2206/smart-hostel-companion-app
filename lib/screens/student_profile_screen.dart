import 'package:flutter/material.dart';

class StudentProfileScreen extends StatelessWidget {
  final Map<String, dynamic> student;

  const StudentProfileScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔹 PROFILE IMAGE
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),

            const SizedBox(height: 20),

            // 🔥 SHOW ALL DATA (AUTO)
            ...student.entries.map((entry) {
              return buildField(entry.key, entry.value);
            }).toList(),

          ],
        ),
      ),
    );
  }

  // 🔹 FIELD UI
  Widget buildField(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          "$title: ${value?.toString() ?? "N/A"}",
          style: const TextStyle(fontSize: 14),
        ),
      ),
    );
  }
}