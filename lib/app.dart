import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants.dart';
import 'core/theme.dart';
import 'providers/providers.dart';

class EmotionApp extends ConsumerWidget {
  const EmotionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Emotion Learning',
      theme: buildModernTheme(),
      initialRoute: AppRoutes.login,
      onGenerateRoute: router.onGenerateRoute,
    );
  }
}

