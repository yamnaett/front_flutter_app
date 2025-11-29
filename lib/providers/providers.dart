import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_router.dart';
import '../core/api_client.dart';
import '../core/secure_storage_service.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/auth/domain/user_model.dart';
import '../features/courses/data/course_repository.dart';
import '../features/courses/domain/course_model.dart';
import '../features/session/camera_service.dart';
import '../features/session/emotion_service.dart';

final secureStorageProvider =
    Provider<SecureStorageService>((_) => const SecureStorageService());

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.watch(secureStorageProvider)),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(apiClientProvider)),
);

final courseRepositoryProvider = Provider<CourseRepository>(
  (ref) => CourseRepository(ref.watch(apiClientProvider)),
);

final emotionServiceProvider = Provider<EmotionService>(
  (ref) => EmotionService(ref.watch(apiClientProvider)),
);

final cameraServiceProvider = Provider<CameraService>(
  (_) => CameraService(),
);

final appRouterProvider = Provider<AppRouter>((_) => AppRouter());

final authControllerProvider =
    StateNotifierProvider<AuthController, AsyncValue<UserModel?>>(
  (ref) => AuthController(
    ref.watch(authRepositoryProvider),
    ref.watch(secureStorageProvider),
  ),
);

final coursesProvider = FutureProvider<List<Course>>(
  (ref) => ref.watch(courseRepositoryProvider).fetchCourses(),
);

class AuthController extends StateNotifier<AsyncValue<UserModel?>> {
  AuthController(this._authRepository, this._storage)
      : super(const AsyncValue.data(null));

  final AuthRepository _authRepository;
  final SecureStorageService _storage;

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final token = await _authRepository.login(email, password);
      await _storage.saveToken(token);
      final role = email.contains('prof')
          ? UserRole.professor
          : UserRole.student; // basic heuristic for demo
      state = AsyncValue.data(
        UserModel(
          id: 'user-${DateTime.now().millisecondsSinceEpoch}',
          name: email.split('@').first,
          email: email,
          role: role,
        ),
      );
    } catch (error, stack) {
      state = AsyncValue.error(error, stack);
    }
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    state = const AsyncValue.loading();
    try {
      await _authRepository.register(name, email, password, role.name);
      await login(email, password);
    } catch (error, stack) {
      state = AsyncValue.error(error, stack);
    }
  }

  Future<void> logout() async {
    await _storage.deleteToken();
    state = const AsyncValue.data(null);
  }
}

