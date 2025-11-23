// lib/features/trainer/presentation/trainer_clients_screen.dart
import 'package:flutter/material.dart';

class TrainerClientsScreen extends StatelessWidget {
  const TrainerClientsScreen({super.key});

  final List<Map<String, dynamic>> clients = const [
    {
      "name": "Michael Chen",
      "program": "Muscle Building Pro",
      "progress": 78,
      "photo": "https://i.pravatar.cc/150?img=1",
    },
    {
      "name": "Emily Rodriguez",
      "program": "Fat Loss Extreme",
      "progress": 92,
      "photo": "https://i.pravatar.cc/150?img=2",
    },
    {
      "name": "David Kim",
      "program": "Strength & Power",
      "progress": 65,
      "photo": "https://i.pravatar.cc/150?img=3",
    },
    {
      "name": "Sarah Anderson",
      "program": "Beginner Transformation",
      "progress": 45,
      "photo": "https://i.pravatar.cc/ Aragon?img=4",
    },
    {
      "name": "James Wilson",
      "program": "Muscle Building Pro",
      "progress": 88,
      "photo": "https://i.pravatar.cc/150?img=5",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Assigned Users"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [Icon(Icons.filter_list), SizedBox(width: 16)],
      ),
      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search clients...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          // CLIENTS LIST
          Expanded(
            child: ListView.builder(
              itemCount: clients.length,
              itemBuilder: (context, index) {
                final client = clients[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(client["photo"]),
                    ),
                    title: Text(
                      client["name"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          client["program"],
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: client["progress"] / 100,
                                backgroundColor: Colors.grey[300],
                                color: Colors.deepPurple,
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "${client["progress"]}%",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Viewing ${client["name"]}'s profile...",
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
