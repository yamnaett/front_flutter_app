import 'package:dio/dio.dart';

import 'constants.dart';
import 'secure_storage_service.dart';

class ApiClient {
  ApiClient(this.storage)
      : dio = Dio(
          BaseOptions(
            baseUrl: AppConstants.apiBaseUrl,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.readToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // In a real app send error to a logger / crashlytics.
          return handler.next(error);
        },
      ),
    );
  }

  final Dio dio;
  final SecureStorageService storage;
}

