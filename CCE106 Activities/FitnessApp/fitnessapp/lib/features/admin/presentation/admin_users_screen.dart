// lib/features/admin/presentation/admin_users_screen.dart
import 'package:flutter/material.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  final List<Map<String, dynamic>> _allUsers = [
    {
      "name": "Patrick Johnson",
      "email": "patrick.j@example.com",
      "status": "Active",
      "joined": "2 hours ago",
      "isBanned": false,
    },
    {
      "name": "David Martinez",
      "email": "david.m@example.com",
      "status": "Suspended",
      "joined": "Jan 15, 2025",
      "isBanned": true,
    },
    {
      "name": "Emily Chen",
      "email": "emily.chen@example.com",
      "status": "Active",
      "joined": "Dec 28, 2024",
      "isBanned": false,
    },
    {
      "name": "James Wilson",
      "email": "james.w@example.com",
      "status": "Active",
      "joined": "Jan 3, 2025",
      "isBanned": false,
    },
    {
      "name": "Olivia Brown",
      "email": "olivia.b@example.com",
      "status": "Active",
      "joined": "4 days ago",
      "isBanned": false,
    },
  ];

  List<Map<String, dynamic>> get _filteredUsers {
    if (_searchQuery.isEmpty) return _allUsers;
    return _allUsers
        .where(
          (user) =>
              user["name"].toLowerCase().contains(_searchQuery.toLowerCase()) ||
              user["email"].toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  void _toggleBan(int index) {
    setState(() {
      _allUsers[index]["isBanned"] = !_allUsers[index]["isBanned"];
      _allUsers[index]["status"] = _allUsers[index]["isBanned"]
          ? "Suspended"
          : "Active";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "${_allUsers[index]["name"]} has been ${_allUsers[index]["isBanned"] ? "banned" : "unbanned"}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text("User Management"),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search users...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Users",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "1,247",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredUsers.length,
              itemBuilder: (context, index) {
                final user = _filteredUsers[index];
                final bool isBanned = user["isBanned"];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[300],
                      child: Text(
                        user["name"][0],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    title: Text(
                      user["name"],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user["email"],
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 14,
                              color: Colors.grey[500],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              user["joined"],
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isBanned
                                ? Colors.red[100]
                                : Colors.green[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            user["status"],
                            style: TextStyle(
                              color: isBanned
                                  ? Colors.red[800]
                                  : Colors.green[800],
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: Icon(
                            isBanned ? Icons.lock_open : Icons.lock_outline,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => _toggleBan(_allUsers.indexOf(user)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.redAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Manual user creation coming soon")),
          );
        },
      ),
    );
  }
}
