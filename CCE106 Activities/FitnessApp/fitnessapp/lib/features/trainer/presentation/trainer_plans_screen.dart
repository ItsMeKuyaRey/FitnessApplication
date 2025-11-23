// lib/features/trainer/presentation/trainer_plans_screen.dart
import 'package:flutter/material.dart';

class TrainerPlansScreen extends StatelessWidget {
  TrainerPlansScreen({super.key});

  final List<Map<String, dynamic>> plans = [
    {
      "title": "Full Body Strength",
      "duration": "8 weeks",
      "users": 15,
      "image":
          "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=400",
    },
    {
      "title": "Cardio Blast",
      "duration": "6 weeks",
      "users": 41,
      "image":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500",
    },
    {
      "title": "Beginner Yoga",
      "duration": "4 weeks",
      "users": 38,
      "image":
          "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400",
    },
    {
      "title": "HIIT Training",
      "duration": "12 weeks",
      "users": 29,
      "image":
          "https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=400",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Workout Plans"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [Icon(Icons.search), SizedBox(width: 16)],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    plan["image"],
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 160,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.broken_image,
                          size: 60,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TITLE
                      Text(
                        plan["title"],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 20,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Duration: ${plan["duration"]}",
                            style: const TextStyle(color: Colors.black87),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.people,
                            size: 20,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${plan["users"]} users",
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.edit, size: 18),
                            label: const Text("Edit"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.visibility, size: 18),
                            label: const Text("View"),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          const Spacer(),

                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.cookie,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, size: 32),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Create New Workout Plan — Coming Soon King!"),
            ),
          );
        },
      ),
    );
  }
}
