import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/doctor_provider.dart';

class DoctorScheduleScreen extends StatelessWidget {
  const DoctorScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DoctorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Doctor Management")),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            // 🔹 TODAY DOCTOR
            if (provider.todayDoctor != null)
              Card(
                child: ListTile(
                  title: Text(provider.todayDoctor!.name),
                  subtitle: Text(
                      "${provider.todayDoctor!.specialization}\nTime: ${provider.todayDoctor!.visitingTime}"),
                  trailing: const Icon(Icons.local_hospital),
                ),
              )
            else
              const Text("No Doctor Assigned Today"),

            const SizedBox(height: 10),

            // 🔹 APPOINTMENTS
            Expanded(
              child: ListView.builder(
                itemCount: provider.appointments.length,
                itemBuilder: (context, index) {
                  final appt = provider.appointments[index];

                  return Card(
                    child: ListTile(
                      title: Text(appt.studentName),
                      subtitle: Text(
                          "Room: ${appt.roomNumber}\nIssue: ${appt.issue}\nStatus: ${appt.status}"),

                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          provider.updateAppointmentStatus(
                              appt.id, value);
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'Approved',
                            child: Text('Approve'),
                          ),
                          const PopupMenuItem(
                            value: 'Completed',
                            child: Text('Complete'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}