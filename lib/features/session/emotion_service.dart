import '../../core/api_client.dart';

class EmotionService {
  EmotionService(this._client);

  final ApiClient _client;

  Future<void> postEmotion({
    required String sessionId,
    required double frustrationScore,
    Map<String, dynamic>? meta,
  }) async {
    await _client.dio.post(
      '/sessions/$sessionId/emotion',
      data: {
        'frustrationScore': frustrationScore,
        'timestamp': DateTime.now().toUtc().toIso8601String(),
        'meta': meta ?? {'source': 'app', 'method': 'mock'},
      },
    );
  }
}
