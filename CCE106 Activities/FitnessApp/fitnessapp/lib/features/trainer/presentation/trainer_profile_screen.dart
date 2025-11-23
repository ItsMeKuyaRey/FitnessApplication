// lib/features/trainer/presentation/trainer_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TrainerProfileScreen extends StatelessWidget {
  const TrainerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [Icon(Icons.edit), SizedBox(width: 16)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://i.pravatar.cc/300?img=12"),
            ),
            const SizedBox(height: 16),
            const Text(
              "Alex Johnson",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Certified Personal Trainer",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const Text(
              "5 Years Experience",
              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionTitle("Personal Information"),
            _buildInfoRow("Name", "Alex Johnson", Icons.person),
            _buildInfoRow("Email", "alex.johnson@fitpro.com", Icons.email),
            _buildInfoRow("Phone", "+1 (555) 123-4567", Icons.phone),
            _buildInfoRow(
              "Specialization",
              "ACSM Certified, Nutrition Specialist",
              Icons.fitness_center,
            ),
            _buildInfoRow("Experience", "5 Years", Icons.timer),

            const SizedBox(height: 32),

            _buildSectionTitle("Account & Settings"),
            _buildSettingRow("Change Password", Icons.lock, isSwitch: false),
            _buildSettingRow(
              "Notification Preferences",
              Icons.notifications,
              isSwitch: true,
              switchValue: true,
            ),
            _buildSettingRow(
              "Switch Role",
              Icons.swap_horiz,
              isSwitch: false,
              trailing: DropdownButton<String>(
                value: "Trainer",
                items: ["Trainer", "Admin"].map((String role) {
                  return DropdownMenuItem(value: role, child: Text(role));
                }).toList(),
                onChanged: (value) {},
              ),
            ),
            const SizedBox(height: 16),
            _buildSettingRow(
              "Logout",
              Icons.logout,
              isSwitch: false,
              textColor: Colors.red,
              onTap: () {
                FirebaseAuth.instance.signOut();
              },
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        label,
        style: const TextStyle(color: Colors.grey, fontSize: 14),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(Icons.edit, color: Colors.grey, size: 20),
    );
  }

  Widget _buildSettingRow(
    String title,
    IconData icon, {
    bool isSwitch = false,
    bool switchValue = false,
    Widget? trailing,
    Color? textColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: textColor ?? Colors.deepPurple),
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing:
          trailing ??
          (isSwitch
              ? Switch(
                  value: switchValue,
                  onChanged: (v) {},
                  activeColor: Colors.deepPurple,
                )
              : const Icon(Icons.arrow_forward_ios, size: 18)),
      onTap: onTap,
    );
  }
}
