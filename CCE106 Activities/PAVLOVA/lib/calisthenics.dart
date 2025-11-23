import 'package:flutter/material.dart';

class Pavlova extends StatelessWidget {
  const Pavlova({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          // Green header with title
          Container(
            color: Colors.green,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: const Center(
              child: Text(
                "Strawberry Pavlova",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // Image
          Image.asset(
            'assets/download.jpeg',
            fit: BoxFit.cover,
            height: 230,
            width: double.infinity,
          ),

          // Title below image
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Center(
              child: Text(
                'Strawberry Pavlova',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Description
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Text(
              'Pavlova is a meringue-based dessert known for its crisp, airy crust '
                  'and soft, marshmallow-like interior. It’s typically topped with whipped cream '
                  'and fresh fruit, and is a popular dessert in Australia and New Zealand, '
                  'named after the Russian ballerina Anna Pavlova.',
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16.5),
            ),
          ),

          // Star rating + reviews
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.star, color: Colors.green),
              Icon(Icons.star, color: Colors.green),
              Icon(Icons.star_border),
              Icon(Icons.star_border),
              Icon(Icons.star_border),
              SizedBox(width: 10),
              Text(
                "50 Reviews",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // Info Row (Prep, Cook, Food)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                InfoItem(icon: Icons.timer, label: "PREP", value: "25 minutes"),
                InfoItem(icon: Icons.restaurant, label: "COOK", value: "40 minutes"),
                InfoItem(icon: Icons.fastfood, label: "FOOD", value: "20 minutes"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// A reusable widget for the bottom info section
class InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(value),
      ],
    );
  }
}
