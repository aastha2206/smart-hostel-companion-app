import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/leave_provider.dart';

class LeaveRequestsScreen extends StatelessWidget {
  const LeaveRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LeaveProvider>(context);
    final requests = provider.requests;

    return Scaffold(
      appBar: AppBar(title: const Text("Leave Requests")),

      body: requests.isEmpty
          ? const Center(child: Text("No Leave Requests"))
          : ListView.builder(
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final req = requests[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // 🔹 NAME
                        Text(
                          req['name'] ?? "",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        // 🔹 BASIC INFO
                        Text("Room: ${req['room'] ?? ''}"),
                        Text("Reason: ${req['reason'] ?? ''}"),
                        Text("From: ${req['fromDate'] ?? ''}"),
                        Text("To: ${req['toDate'] ?? ''}"),

                        const SizedBox(height: 8),

                        // 📞 PARENT CONTACT
                        GestureDetector(
                          onTap: () {
                            debugPrint(
                                "Call: ${req['parentContact'] ?? ''}");
                          },
                          child: Text(
                            "Parent Contact: ${req['parentContact'] ?? 'N/A'}",
                            style: const TextStyle(color: Colors.blue),
                          ),
                        ),

                        const SizedBox(height: 6),

                        // 👨‍👩‍👧 PARENT INFORMED
                        Row(
                          children: [
                            const Text("Parent Informed: "),
                            Icon(
                              req['parentInformed'] == true
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: req['parentInformed'] == true
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // 🔹 STATUS
                        Text(
                          "Status: ${req['status']}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: req['status'] == 'approved'
                                ? Colors.green
                                : req['status'] == 'rejected'
                                    ? Colors.red
                                    : Colors.orange,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // 🔘 ACTION BUTTONS
                        if (req['status'] == 'pending')
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  provider.approve(req['id']);
                                },
                                child: const Text("Approve"),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton(
                                onPressed: () {
                                  provider.reject(req['id']);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                child: const Text("Reject"),
                              ),
                            ],
                          )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}