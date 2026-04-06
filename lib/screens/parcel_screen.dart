import 'package:flutter/material.dart';

class ParcelScreen extends StatefulWidget {
  const ParcelScreen({super.key});

  @override
  State<ParcelScreen> createState() => _ParcelScreenState();
}

class _ParcelScreenState extends State<ParcelScreen> {
  List<Map<String, String>> parcels = [
    {
      "id": "TRK-9021",
      "student": "Amit Patil",
      "room": "C-102",
      "status": "Pending"
    },
    {
      "id": "TRK-4412",
      "student": "Sneha Kulkarni",
      "room": "D-204",
      "status": "Collected"
    },
  ];

  void markCollected(int index) {
    setState(() {
      parcels[index]["status"] = "Collected";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parcels")),
      body: ListView.builder(
        itemCount: parcels.length,
        itemBuilder: (context, index) {
          final p = parcels[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(p["id"]!),
              subtitle: Text("${p["student"]} • Room ${p["room"]}"),
              trailing: ElevatedButton(
                onPressed: p["status"] == "Collected"
                    ? null
                    : () => markCollected(index),
                child: Text(p["status"]!),
              ),
            ),
          );
        },
      ),
    );
  }
}