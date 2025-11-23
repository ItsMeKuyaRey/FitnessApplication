// lib/features/user/presentation/screens/user_workouts_screen.dart
import 'package:flutter/material.dart';

class UserWorkoutsScreen extends StatelessWidget {
  const UserWorkoutsScreen({super.key});

  static final List<Map<String, dynamic>> workouts = [
    {
      "title": "Full Body Strength",
      "trainer": "Trainer Alex Johnson",
      "type": "Strength",
      "duration": "45 min",
      "image":
          "https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=800&q=80",

    },
    {
      "title": "HIIT Cardio Blast",
      "trainer": "Trainer Sarah Miller",
      "type": "Cardio",
      "duration": "30 min",
      "image":
          "https://images.pexels.com/photos/3757375/pexels-photo-3757375.jpeg?auto=compress&cs=tinysrgb&w=8000",

    },
    {
      "title": "Morning Yoga Flow",
      "trainer": "Trainer Emma Davis",
      "type": "Yoga",
      "duration": "25 min",
      "image":
          "https://images.unsplash.com/photo-1549570652-97324981a6fd?auto=format&fit=crop&w=800&q=80",

    },
    {
      "title": "Lower Body Power",
      "trainer": "Trainer Mike Chen",
      "type": "Strength",
      "duration": "50 min",
      "image":
          "https://images.pexels.com/photos/1552101/pexels-photo-1552101.jpeg?w=800&q=80",

    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Workouts",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_outlined, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          final w = workouts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    w["image"] as String,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) => progress == null
                        ? child
                        : Container(
                            height: 200,
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                    errorBuilder: (_, __, ___) => Container(
                      height: 200,
                      color: Colors.red[50],
                      child: const Icon(Icons.error, color: Colors.red),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        w["title"] as String,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        w["trainer"] as String,
                        style: TextStyle(color: Colors.grey[600], fontSize: 15),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _tag(w["type"] as String),
                          const SizedBox(width: 12),
                          _tag(w["duration"] as String),
                        ],
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Start Workout",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
    );
  }
}
