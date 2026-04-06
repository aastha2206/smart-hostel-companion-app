import 'package:flutter/material.dart';

class ActionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const ActionTile({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}