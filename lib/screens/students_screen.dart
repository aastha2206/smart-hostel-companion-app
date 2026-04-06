import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'student_profile_screen.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  List students = [];

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  // 🔥 LOAD JSON FILE
  Future<void> loadStudents() async {
    try {
      final String response = await rootBundle
          .loadString('lib/data/student_profile_schema_v1.json');

      print("✅ JSON LOADED:");
      print(response);

      final data = json.decode(response);

      setState(() {
        // ✅ Handles both single object and list
        students = data is List ? data : [data];
      });
    } catch (e) {
      print("❌ ERROR LOADING JSON: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Students")),

      body: students.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),

                    // ✅ NULL SAFE
                    title: Text(
                      student["name"]?.toString() ?? "No Name",
                    ),

                    subtitle: Text(
                      "Room: ${student["roomNo"]?.toString() ?? "N/A"}",
                    ),

                    trailing: Text(
                      student["status"]?.toString() ?? "",
                      style: TextStyle(
                        color: student["status"] == "Present"
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // 🔥 CLICK → PROFILE
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              StudentProfileScreen(student: student),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}