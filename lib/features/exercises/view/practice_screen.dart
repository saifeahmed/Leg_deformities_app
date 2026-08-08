import 'package:flutter/material.dart';

import '../../../core/constants/routes.dart';
import 'acl_exercises_screen.dart';
import 'genu_varum_exercises_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});
  static const id = Routes.practice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise Categories'),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCard(
                context,
                icon: Icons.accessibility_new,
                title: 'Genu Varum',
                subtitle: 'Bow legs correction',
                color: Colors.lightBlueAccent,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const GenuVarumExercisesScreen()),
                ),
              ),
              const SizedBox(height: 30),
              _buildCard(
                context,
                icon: Icons.directions_run,
                title: 'ACL Recovery',
                subtitle: 'ACL injury rehab',
                color: Colors.lightBlueAccent,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AclExercisesScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SizedBox(
          width: double.infinity,
          height: 140,
          child: Row(
            children: [
              Container(
                width: 100,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius:
                      const BorderRadius.horizontal(left: Radius.circular(16)),
                ),
                child: Icon(icon, size: 50, color: Colors.white),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        subtitle,
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
