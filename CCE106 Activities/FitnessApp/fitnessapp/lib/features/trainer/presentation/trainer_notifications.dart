// lib/features/trainer/presentation/trainer_notifications.dart
import 'package:flutter/material.dart';

class TrainerNotificationsScreen extends StatelessWidget {
  const TrainerNotificationsScreen({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {
      "title": "System Update Available",
      "subtitle": "New features and performance improvements are ready",
      "time": "2m ago",
      "icon": Icons.update,
      "color": Colors.blue,
      "read": false,
    },
    {
      "title": "Plan Completed!",
      "subtitle": "Sarah Anderson just completed 'Weight Loss Pro'",
      "time": "15m ago",
      "icon": Icons.check_circle,
      "color": Colors.green,
      "read": false,
    },
    {
      "title": "New Message",
      "subtitle": "Mike Davis sent you a message about diet plan",
      "time": "1h ago",
      "icon": Icons.message,
      "color": Colors.orange,
      "read": true,
    },
    {
      "title": "Payment Issue",
      "subtitle": "Payment failed for premium subscription",
      "time": "3h ago",
      "icon": Icons.payment,
      "color": Colors.red,
      "read": true,
    },
    {
      "title": "Client Achievement",
      "subtitle": "David Kim just hit 30-day workout streak!",
      "time": "1d ago",
      "icon": Icons.emoji_events,
      "color": Colors.purple,
      "read": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    int unreadCount = notifications.where((n) => !n["read"]).length;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Stack(
            children: [
              const Icon(Icons.notifications, size: 28),
              if (unreadCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      unreadCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "System Alerts",
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: const Text(
                      "User Updates",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search notifications...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.tune),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  "Mark All as Read",
                  style: TextStyle(color: Colors.deepPurple),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final n = notifications[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: n["color"].withOpacity(0.2),
                    child: Icon(n["icon"], color: n["color"]),
                  ),
                  title: Text(
                    n["title"],
                    style: TextStyle(
                      fontWeight: n["read"]
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(n["subtitle"]),
                  trailing: Text(
                    n["time"],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Opening ${n["title"]}")),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
