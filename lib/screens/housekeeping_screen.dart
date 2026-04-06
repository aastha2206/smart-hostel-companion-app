import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/housekeeping_provider.dart';
import '../utils/constants.dart';

class HousekeepingScreen extends StatelessWidget {
  const HousekeepingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HousekeepingProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Housekeeping Management"),
      ),

      body: provider.feedbacks.isEmpty
          ? const Center(child: Text("No Feedback Yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.feedbacks.length,
              itemBuilder: (context, index) {
                final feedback = provider.feedbacks[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // 🔹 NAME + ROOM
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            feedback["student"],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold),
                          ),
                          Text("Room: ${feedback["room"]}"),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // ⭐ RATING
                      Row(
                        children: List.generate(5, (i) {
                          return Icon(
                            i < feedback["rating"]
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                          );
                        }),
                      ),

                      const SizedBox(height: 8),

                      // 📝 COMMENT
                      Text(feedback["comment"]),

                      const SizedBox(height: 10),

                      // 📅 DATE
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          feedback["date"],
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}