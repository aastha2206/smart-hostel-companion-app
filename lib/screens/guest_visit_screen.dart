import 'package:flutter/material.dart';

class GuestVisitScreen extends StatefulWidget {
  const GuestVisitScreen({super.key});

  @override
  State<GuestVisitScreen> createState() => _GuestVisitScreenState();
}

class _GuestVisitScreenState extends State<GuestVisitScreen> {
  List<Map<String, dynamic>> guests = [
    {
      "name": "Rahul Sharma",
      "student": "Amit Patil",
      "room": "C-102",
      "relation": "Father",
      "time": "10:30 AM",
      "status": "Pending"
    },
    {
      "name": "Priya Mehta",
      "student": "Sneha Kulkarni",
      "room": "D-204",
      "relation": "Friend",
      "time": "12:00 PM",
      "status": "Approved"
    },
  ];

  void updateStatus(int index, String status) {
    setState(() {
      guests[index]["status"] = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guest Visits")),
      body: ListView.builder(
        itemCount: guests.length,
        itemBuilder: (context, index) {
          final guest = guests[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(guest["name"]),
              subtitle: Text(
                  "${guest["student"]} • Room ${guest["room"]}\nRelation: ${guest["relation"]}\nTime: ${guest["time"]}"),
              trailing: PopupMenuButton(
                onSelected: (value) => updateStatus(index, value),
                itemBuilder: (context) => const [
                  PopupMenuItem(value: "Approved", child: Text("Approve")),
                  PopupMenuItem(value: "Rejected", child: Text("Reject")),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}