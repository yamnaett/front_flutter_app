class Course {
  const Course({
    required this.id,
    required this.title,
    required this.teacherName,
    required this.description,
    required this.createdAt,
    required this.enrolled,
  });

  final String id;
  final String title;
  final String teacherName;
  final String description;
  final DateTime createdAt;
  final bool enrolled;

  Course copyWith({bool? enrolled}) => Course(
        id: id,
        title: title,
        teacherName: teacherName,
        description: description,
        createdAt: createdAt,
        enrolled: enrolled ?? this.enrolled,
      );
}

