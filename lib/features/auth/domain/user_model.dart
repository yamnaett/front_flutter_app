enum UserRole { student, professor }

class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;

  bool get isProfessor => role == UserRole.professor;
}

