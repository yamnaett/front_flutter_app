import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants.dart';
import '../../../core/theme.dart';
import '../../../providers/providers.dart';
import '../../../shared_widgets/animated_bottom_nav.dart';
import '../../../shared_widgets/glass_course_card.dart';
import '../../../shared_widgets/modern_button.dart';
class StudentHomePage extends ConsumerStatefulWidget {
  const StudentHomePage({super.key});

  @override
  ConsumerState<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends ConsumerState<StudentHomePage> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final coursesAsync = ref.watch(coursesProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(coursesProvider),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
          children: [
            _Header(userName: user?.name ?? 'Explorateur'),
            const SizedBox(height: 20),
            AnimationLimiter(
              child: Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: LucideIcons.bookOpen,
                      label: 'Cours complétés',
                      value: '12',
                      progress: 0.7,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: LucideIcons.timer,
                      label: 'Temps d’étude',
                      value: '4h12',
                      progress: 0.55,
                      gradient: secondaryGradient,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: LucideIcons.flame,
                      label: 'Streak',
                      value: '8 jours',
                      progress: 0.85,
                      gradient: accentGradient,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _ContinueCard(onTap: () => Navigator.pushNamed(context, AppRoutes.session)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Cours recommandés',
                    style: Theme.of(context).textTheme.titleMedium),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.courses),
                  child: const Text('Tout voir'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 240,
              child: coursesAsync.when(
                data: (courses) => ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: courses.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return SizedBox(
                      width: 260,
                      child: GlassCourseCard(
                        course: course,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.courseDetail,
                          arguments: course,
                        ),
                      ),
                    );
                  },
                ).animate().fade(),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text(error.toString())),
              ),
            ),
            const SizedBox(height: 24),
            _RecommendationCard(
              onPressed: () {},
              message:
                  'Pause respiration guidée recommandée 💡. Cela réduit la frustration de 32%.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: AnimatedBottomNav(
        currentIndex: _navIndex,
        onChanged: (value) {
          setState(() => _navIndex = value);
          switch (value) {
            case 1:
              Navigator.pushNamed(context, AppRoutes.courses);
              break;
            case 2:
              Navigator.pushNamed(context, AppRoutes.session);
              break;
            case 3:
              Navigator.pushNamed(context, AppRoutes.history);
              break;
            case 4:
              Navigator.pushNamed(context, AppRoutes.settings);
              break;
            default:
              break;
          }
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: primaryGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withValues(alpha: 0.3),
            blurRadius: 25,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: AppPalette.primaryStart),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bonjour $userName 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    )),
                const SizedBox(height: 8),
                Text(
                  'Ta prochaine session émotionnelle est prête.',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(LucideIcons.bell),
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.progress,
    this.gradient,
  });

  final IconData icon;
  final String label;
  final String value;
  final double progress;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.staggeredList(
      position: label.hashCode,
      duration: const Duration(milliseconds: 500),
      child: SlideAnimation(
        horizontalOffset: 50,
        child: FadeInAnimation(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: gradient ??
                  const LinearGradient(
                    colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
                  ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(height: 12),
                Text(value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    )),
                Text(label, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Continuer où tu en étais',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Neurosciences & émotions • 12 min restantes',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 0.6,
            borderRadius: BorderRadius.circular(8),
            backgroundColor: Colors.grey.shade200,
            valueColor: const AlwaysStoppedAnimation(AppPalette.primaryStart),
          ),
          const SizedBox(height: 16),
          ModernButton(
            label: 'Reprendre',
            icon: LucideIcons.play,
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.onPressed,
    required this.message,
  });

  final VoidCallback onPressed;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: secondaryGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.lightbulb, color: Colors.white, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Text(message,
                style: const TextStyle(color: Colors.white, fontSize: 16)),
          ),
          SizedBox(
            width: 120,
            child: ModernButton(
              label: 'Voir',
              onPressed: onPressed,
              expand: true,
            ),
          ),
        ],
      ),
    );
  }
}

