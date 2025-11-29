import 'package:dio/dio.dart';

import '../../../core/api_client.dart';
import '../domain/course_model.dart';

class CourseRepository {
  CourseRepository(this._client);

  final ApiClient _client;

  Future<List<Course>> fetchCourses() async {
    try {
      final response = await _client.dio.get('/courses');
      final data = response.data as List<dynamic>;
      return data
          .map(
            (raw) => Course(
              id: raw['id'].toString(),
              title: raw['title'] ?? 'Cours',
              teacherName: raw['teacher'] ?? 'Professeur',
              description: raw['description'] ?? '',
              createdAt:
                  DateTime.tryParse(raw['createdAt'] ?? '') ?? DateTime.now(),
              enrolled: raw['enrolled'] ?? false,
            ),
          )
          .toList();
    } on DioException {
      return _mockCourses;
    }
  }

  List<Course> get _mockCourses => [
        Course(
          id: '1',
          title: 'Neurosciences & apprentissage',
          teacherName: 'Pr. Martin',
          description:
              'Comprendre comment les émotions influencent la mémorisation.',
          createdAt: DateTime(2024, 11, 5),
          enrolled: true,
        ),
        Course(
          id: '2',
          title: 'Méthodologie de projet',
          teacherName: 'Dr. Rossi',
          description: 'Planifier un projet collaboratif efficace.',
          createdAt: DateTime(2024, 10, 12),
          enrolled: false,
        ),
        Course(
          id: '3',
          title: 'Communication orale',
          teacherName: 'Mme Dupont',
          description: 'Pitcher ses idées avec confiance.',
          createdAt: DateTime(2024, 9, 2),
          enrolled: true,
        ),
      ];
}

