import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sessions = List.generate(
      6,
      (index) => _HistoryEntry(
        date: DateTime.now().subtract(Duration(days: index * 2)),
        score: 0.2 * index,
        recommendation: 'Respiration guidée',
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Historique des sessions')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final entry = sessions[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                'Session du ${entry.dateDisplay}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Recommandation: ${entry.recommendation}'),
              trailing: Chip(
                label: Text('Score ${(entry.score * 100).toStringAsFixed(0)}%'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HistoryEntry {
  _HistoryEntry({
    required this.date,
    required this.score,
    required this.recommendation,
  });

  final DateTime date;
  final double score;
  final String recommendation;

  String get dateDisplay =>
      '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}';
}

