import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/constants.dart';
import '../providers/sos_provider.dart';
import '../providers/leave_provider.dart';
import '../providers/complaint_provider.dart';

import 'sos_alerts_screen.dart';
import 'leave_requests_screen.dart';
import 'complaints_screen.dart';
import 'students_screen.dart';
import 'profile_screen.dart';
import 'doctor_schedule_screen.dart';
import 'housekeeping_screen.dart';

// 👉 Create these screens (temporary if not yet made)
import 'guest_visit_screen.dart';
import 'events_screen.dart';
import 'parcel_screen.dart';

class WardenHomeScreen extends StatefulWidget {
  const WardenHomeScreen({super.key});

  @override
  State<WardenHomeScreen> createState() => _WardenHomeScreenState();
}

class _WardenHomeScreenState extends State<WardenHomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 3) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _homeContent(),
      const ProfileScreen(),
      const SOSAlertsScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: screens[_selectedIndex]),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(
              icon: Icon(Icons.warning), label: "SOS"),
          BottomNavigationBarItem(
              icon: Icon(Icons.logout), label: "Logout"),
        ],
      ),
    );
  }

  // 🔹 HOME CONTENT
  Widget _homeContent() {
    final sosProvider = Provider.of<SOSProvider>(context);
    final leaveProvider = Provider.of<LeaveProvider>(context);
    final complaintProvider = Provider.of<ComplaintProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Warden Dashboard",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Icon(Icons.notifications, color: AppColors.textPrimary)
            ],
          ),

          const SizedBox(height: 20),

          // PROFILE CARD
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: const [
                CircleAvatar(radius: 30),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Mr. Sharma",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Hostel Warden"),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔴 SOS ALERT
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const SOSAlertsScreen()),
              );
            },
            child: buildCard(
              color: AppColors.danger.withOpacity(0.1),
              icon: Icons.warning,
              title: "SOS Alerts (${sosProvider.activeAlerts.length})",
              subtitle: "View and respond to emergencies",
            ),
          ),

          const SizedBox(height: 15),

          // 🟡 LEAVE REQUESTS
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const LeaveRequestsScreen()),
              );
            },
            child: buildCard(
              color: AppColors.primary.withOpacity(0.1),
              icon: Icons.assignment,
              title: "Leave Requests (${leaveProvider.count})",
              subtitle: "Manage student leave requests",
            ),
          ),

          const SizedBox(height: 15),

          // 🔵 COMPLAINTS
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const ComplaintsScreen()),
              );
            },
            child: buildCard(
              color: AppColors.secondary.withOpacity(0.1),
              icon: Icons.report,
              title: "Complaints (${complaintProvider.count})",
              subtitle: "View and resolve complaints",
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Quick Controls",
            style:
                TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            children: [

              // 👥 STUDENTS
              QuickItem(
                Icons.people,
                "Students",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const StudentsScreen()),
                  );
                },
              ),

              // 🧹 HOUSEKEEPING
              QuickItem(
                Icons.cleaning_services,
                "Housekeeping",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const HousekeepingScreen()),
                  );
                },
              ),

              // 🏥 DOCTOR
              QuickItem(
                Icons.local_hospital,
                "Doctor",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const DoctorScheduleScreen()),
                  );
                },
              ),

              // 👤 GUEST VISIT
              QuickItem(
                Icons.person_add,
                "Guest Visit",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const GuestVisitScreen()),
                  );
                },
              ),

              // 🎉 EVENTS
              QuickItem(
                Icons.event,
                "Events",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const EventsScreen()),
                  );
                },
              ),

              QuickItem(
                  Icons.inventory,
                  "Parcels",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ParcelScreen()),
                    );
                  },
                ),

              // 📢 NOTICES
              QuickItem(
                Icons.campaign,
                "Notices",
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      TextEditingController controller =
                          TextEditingController();

                      return AlertDialog(
                        title: const Text("Send Announcement"),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                              hintText: "Enter message"),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("Send"),
                          )
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔹 CARD UI
  Widget buildCard({
    required Color color,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.black),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(subtitle,
                    style:
                        const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}

// 🔹 QUICK ITEM
class QuickItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const QuickItem(this.icon, this.title,
      {this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.cardSoft,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(icon, color: AppColors.secondary),
          ),
          const SizedBox(height: 8),
          Text(title),
        ],
      ),
    );
  }
}