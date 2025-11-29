import 'dart:async';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/providers.dart';
import '../../../shared_widgets/consent_modal.dart';
import '../../courses/domain/course_model.dart';

class SessionPage extends ConsumerStatefulWidget {
  const SessionPage({super.key, this.activeCourse});

  final Course? activeCourse;

  @override
  ConsumerState<SessionPage> createState() => _SessionPageState();
}

class _SessionPageState extends ConsumerState<SessionPage> {
  bool _consentGranted = false;
  bool _cameraReady = false;
  double _lastScore = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _askConsent());
  }

  @override
  void dispose() {
    _timer?.cancel();
    ref.read(cameraServiceProvider).dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(cameraServiceProvider).controller;
    final course = widget.activeCourse;

    return Scaffold(
      appBar: AppBar(title: Text(course?.title ?? 'Session active')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Caméra', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(16),
                ),
                child:
                    _cameraReady &&
                        controller != null &&
                        controller.value.isInitialized
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CameraPreview(controller),
                      )
                    : const Center(
                        child: Text(
                          'Caméra en attente...',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Chip(
                  avatar: Icon(
                    _cameraReady ? Icons.videocam : Icons.videocam_off,
                    color: Colors.white,
                  ),
                  label: Text(
                    _cameraReady ? 'Caméra activée' : 'Caméra inactive',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: _cameraReady
                      ? Colors.green
                      : Colors.redAccent,
                ),
                const SizedBox(width: 12),
                Chip(
                  label: Text(
                    'Score frustration: ${_lastScore.toStringAsFixed(2)}',
                  ),
                ),
              ],
            ),
            if (!_consentGranted)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Consentement requis pour démarrer la capture.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
                ),
              ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: const [
                  _LessonSection(
                    title: 'Théorie',
                    content:
                        'Les émotions influencent la mémoire. Note tes ressentis pendant la leçon.',
                  ),
                  _LessonSection(
                    title: 'Vidéo',
                    content:
                        'Lecture du module vidéo (intégration player externe).',
                  ),
                  _LessonSection(
                    title: 'Quiz rapide',
                    content: 'Question: quelle émotion aide à mieux retenir ?',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _askConsent() async {
    await showConsentDialog(
      context: context,
      onResult: (accepted) {
        setState(() => _consentGranted = accepted);
        if (accepted) {
          _initCamera();
        }
      },
    );
  }

  Future<void> _initCamera() async {
    final cameraService = ref.read(cameraServiceProvider);
    await cameraService.init();
    setState(() => _cameraReady = true);
    _startEmotionLoop();
  }

  void _startEmotionLoop() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 10), (_) => _sendEmotion());
  }

  Future<void> _sendEmotion() async {
    final randomScore = Random().nextDouble();
    setState(() => _lastScore = randomScore);
    try {
      await ref
          .read(emotionServiceProvider)
          .postEmotion(
            sessionId: 'demo-session',
            frustrationScore: randomScore,
          );
    } catch (_) {
      // Ignore errors during local dev; backend might be offline.
    }
  }
}

class _LessonSection extends StatelessWidget {
  const _LessonSection({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(content),
          ],
        ),
      ),
    );
  }
}
