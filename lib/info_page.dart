import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  final int taskCount;

  const InfoPage({super.key, required this.taskCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.analytics,
            size: 80,
            color: Color(0xFFFF5722),
          ),

          const SizedBox(height: 20),

          const Text(
            "Statistik Task 📊",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text(
                  "Total Task",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 10),
                Text(
                  "$taskCount",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF5722),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Halaman ini cuma buat nampilin data tanpa mengubahnya.\n"
            "Ini disebut Stateless Widget.",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}