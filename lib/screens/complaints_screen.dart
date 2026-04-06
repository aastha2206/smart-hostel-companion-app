import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/complaint_provider.dart';

class ComplaintsScreen extends StatelessWidget {
  const ComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ComplaintProvider>(context);
    final complaints = provider.complaints;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Complaints"),
      ),

      body: complaints.isEmpty
          ? const Center(
              child: Text("No Complaints"),
            )
          : ListView.builder(
              itemCount: complaints.length,
              itemBuilder: (context, index) {
                final item = complaints[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(
                      Icons.report,
                      color: Colors.blue,
                    ),

                    // ✅ FIXED HERE
                    title: Text(item['title'] ?? "No Title"),

                    subtitle: Text(
                      "Room: ${item['room'] ?? "N/A"}",
                    ),

                    trailing: item['status'] == 'open'
                        ? ElevatedButton(
                            onPressed: () {
                              provider.resolve(item['id']);
                            },
                            child: const Text("Resolve"),
                          )
                        : const Text(
                            "Resolved",
                            style: TextStyle(color: Colors.green),
                          ),
                  ),
                );
              },
            ),
    );
  }
}