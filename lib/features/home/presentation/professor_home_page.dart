import 'package:flutter/material.dart';

import '../../../core/constants.dart';

class ProfessorHomePage extends StatelessWidget {
  const ProfessorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Espace Professeur'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.build_outlined),
              title: const Text('Gérer les cours'),
              subtitle: const Text('Créer, modifier, supprimer un cours'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.manageCourses),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.leaderboard_outlined),
              title: const Text('Dashboard émotions'),
              subtitle: const Text('Progression, frustration, alertes'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.professorDashboard),
            ),
          ],
        ),
      ),
    );
  }
}

