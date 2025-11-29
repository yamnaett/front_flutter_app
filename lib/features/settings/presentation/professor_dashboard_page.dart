import 'package:flutter/material.dart';

class ProfessorDashboardPage extends StatelessWidget {
  const ProfessorDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final studentsAtRisk = [
      'Alice (Frustration 0.82)',
      'Bilal (Frustration 0.76)',
      'Carla (Inactivité 3 jours)',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Prof')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _KpiCard(label: 'Progression moyenne', value: '78%'),
                _KpiCard(label: 'Frustration moyenne', value: '0.34'),
                _KpiCard(label: 'Sessions actives', value: '12'),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Étudiants à surveiller',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...studentsAtRisk.map(
              (student) => Card(
                child: ListTile(
                  title: Text(student),
                  trailing: TextButton(
                    onPressed: () {},
                    child: const Text('Envoyer remarque'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                value,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

