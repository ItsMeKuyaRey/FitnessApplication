// lib/features/trainer/presentation/trainer_home_tab.dart
import 'package:flutter/material.dart';

class TrainerHomeTab extends StatelessWidget {
  const TrainerHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Trainer Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          CircleAvatar(
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=12"),
            radius: 18,
          ),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=12",
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    "Sebastian Rivera",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text("Senior Trainer", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,

              childAspectRatio: 1.4,
              children: const [
                _StatCard(
                  title: "Active Clients",
                  value: "18",
                  icon: Icons.people,
                  color: Colors.blue,
                ),
                _StatCard(
                  title: "This Week",
                  value: "12",
                  icon: Icons.fitness_center,
                  color: Colors.green,
                ),
                _StatCard(
                  title: "Total Sessions",
                  value: "156",
                  icon: Icons.calendar_today,
                  color: Colors.orange,
                ),
                _StatCard(
                  title: "Revenue",
                  value: "\$4,250",
                  icon: Icons.attach_money,
                  color: Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 32),

            const Text(
              "User Progress Trend",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.show_chart,
                  size: 80,
                  color: Colors.grey[400],
                ),
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: _QuickButton(
                    title: "Create Workout Plan",
                    icon: Icons.add_box,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _QuickButton(
                    title: "Assign Program",
                    icon: Icons.assignment,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: _QuickButton(
                    title: "View Progress Reports",
                    icon: Icons.bar_chart,
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _QuickButton(
                    title: "Message Clients",
                    icon: Icons.message,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _QuickButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _QuickButton({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
