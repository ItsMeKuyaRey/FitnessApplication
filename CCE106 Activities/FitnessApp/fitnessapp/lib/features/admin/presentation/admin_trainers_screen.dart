// lib/features/admin/presentation/admin_trainers_screen.dart
import 'package:flutter/material.dart';

class AdminTrainersScreen extends StatefulWidget {
  const AdminTrainersScreen({super.key});

  @override
  State<AdminTrainersScreen> createState() => _AdminTrainersScreenState();
}

class _AdminTrainersScreenState extends State<AdminTrainersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  List<Map<String, dynamic>> _trainers = [
    {
      "name": "Sarah Johnson",
      "specialty": "HIIT & Strength",
      "status": "Approved",
    },
    {"name": "Mike Chen", "specialty": "Yoga & Mobility", "status": "Pending"},
    {
      "name": "Emma Davis",
      "specialty": "Weight Loss Specialist",
      "status": "Pending",
    },
    {
      "name": "Alex Rivera",
      "specialty": "Powerlifting Coach",
      "status": "Approved",
    },
    {"name": "Lisa Wong", "specialty": "Pilates & Core", "status": "Approved"},
  ];

  List<Map<String, dynamic>> get _filteredTrainers {
    if (_searchQuery.isEmpty) return _trainers;
    return _trainers
        .where(
          (t) =>
              t["name"].toLowerCase().contains(_searchQuery.toLowerCase()) ||
              t["specialty"].toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  void _viewTrainer(Map<String, dynamic> trainer) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Viewing ${trainer['name']}'s profile...")),
    );
  }

  void _editTrainer(Map<String, dynamic> trainer) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Editing ${trainer['name']}...")));
  }

  void _deleteOrRejectTrainer(int index) {
    final trainer = _filteredTrainers[index];
    final isPending = trainer["status"] == "Pending";

    setState(() {
      _trainers.remove(trainer);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isPending
              ? "${trainer['name']}'s application rejected"
              : "${trainer['name']} removed from trainers",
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
        title: const Text("Manage Trainers"),
        elevation: 0,
      ),
      body: Column(
        children: [
          // TOP STATS
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildStat("Total Trainers", "23", Colors.blue),
                const SizedBox(width: 12),
                _buildStat(
                  "Pending",
                  "${_trainers.where((t) => t["status"] == "Pending").length}",
                  Colors.orange,
                ),
                const SizedBox(width: 12),
                _buildStat("Active Plans", "126", Colors.purple),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search trainers...",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredTrainers.length,
              itemBuilder: (context, index) {
                final trainer = _filteredTrainers[index];
                final bool isPending = trainer["status"] == "Pending";

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey[300],
                      child: Text(
                        trainer["name"][0],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    title: Text(
                      trainer["name"],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      trainer["specialty"],
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isPending)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange[100],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Pending",
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Approved",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),

                        const SizedBox(width: 12),

                        IconButton(
                          icon: const Icon(
                            Icons.visibility,
                            color: Colors.blue,
                          ),
                          onPressed: () => _viewTrainer(trainer),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.grey),
                          onPressed: () => _editTrainer(trainer),
                        ),
                        IconButton(
                          icon: Icon(
                            isPending ? Icons.close : Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => _deleteOrRejectTrainer(index),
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
            const SnackBar(content: Text("Invite new trainer (coming soon)")),
          );
        },
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 11),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
