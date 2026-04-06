import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/sos_provider.dart';

class SOSAlertsScreen extends StatelessWidget {
  const SOSAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SOSProvider>(context);

    final alerts = provider.activeAlerts;

    return Scaffold(
      appBar: AppBar(
        title: const Text("SOS Alerts"),
      ),

      body: alerts.isEmpty
          ? const Center(
              child: Text(
                "No Active SOS Alerts",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.warning, color: Colors.red),

                    title: Text(
                      alert["studentName"] ?? "Unknown",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Room: ${alert["room"] ?? "N/A"}"),
                        Text("Time: ${alert["time"] ?? ""}"),
                      ],
                    ),

                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      onPressed: () {
                        // 🔥 FIXED INDEX ISSUE
                        final originalIndex =
                            provider.activeAlerts.indexOf(alert);

                        provider.resolveSOS(originalIndex);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("SOS Resolved"),
                          ),
                        );
                      },
                      child: const Text("Resolve"),
                    ),
                  ),
                );
              },
            ),
    );
  }
}