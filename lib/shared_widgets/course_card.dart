import 'package:flutter/material.dart';

import '../features/courses/domain/course_model.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    required this.onTap,
  });

  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                course.title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Professeur: ${course.teacherName}'),
              const SizedBox(height: 4),
              Text('Ajouté le: ${course.createdAt.toLocal().toShortString()}'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  Chip(
                    label: Text(course.enrolled ? 'Inscrit' : 'Disponible'),
                    backgroundColor: course.enrolled
                        ? Colors.green.withAlpha(38)
                        : Colors.blue.withAlpha(38),
                  ),
                  Chip(
                    label: const Text('🎯 3 recommandations'),
                    backgroundColor: Colors.orange.withAlpha(38),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on DateTime {
  String toShortString() => '${day.toString().padLeft(2, '0')}/'
      '${month.toString().padLeft(2, '0')}/$year';
}

