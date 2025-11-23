// lib/features/user/presentation/user_dashboard.dart
import 'package:fitnessapp/features/user/presentation/screens/user_nutrition_screen.dart';
import 'package:fitnessapp/features/user/presentation/screens/user_profile_screen.dart';
import 'package:fitnessapp/features/user/presentation/screens/user_progress_screen.dart';
import 'package:flutter/material.dart';
import 'screens/user_home_screen.dart';
import 'screens/user_workouts_screen.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = [
    const UserHomeScreen(),
    const UserWorkoutsScreen(),
    const UserNutritionScreen(),
    const UserProgressScreen(),
    const UserProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_outlined),
            label: "Workouts",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu_outlined),
            label: "Nutrition",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart_outlined),
            label: "Progress",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
