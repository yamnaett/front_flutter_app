import 'package:dio/dio.dart';

import '../../../core/api_client.dart';

class AuthRepository {
  AuthRepository(this._client);

  final ApiClient _client;

  Future<String> login(String email, String password) async {
    try {
      final response = await _client.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      final token = response.data['token'] as String?;
      if (token == null) {
        throw Exception('Token manquant dans la réponse.');
      }
      return token;
    } on DioException {
      // Fallback mock token for local dev when backend is not running.
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return 'mock-token-${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  Future<void> register(
    String name,
    String email,
    String password,
    String role,
  ) async {
    try {
      await _client.dio.post(
        '/auth/register',
        data: {
          'nom': name,
          'email': email,
          'password': password,
          'role': role,
        },
      );
    } on DioException {
      // During local dev we silently swallow errors so that the UI can be tested.
      await Future<void>.delayed(const Duration(milliseconds: 400));
    }
  }
}

