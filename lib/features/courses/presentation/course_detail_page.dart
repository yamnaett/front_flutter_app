import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants.dart';
import '../../../core/theme.dart';
import '../../../shared_widgets/modern_button.dart';
import '../domain/course_model.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, this.course});

  final Course? course;

  @override
  Widget build(BuildContext context) {
    final c = course ??
        Course(
          id: '0',
          title: 'Cours',
          teacherName: 'Professeur',
          description: 'Description',
          createdAt: DateTime.now(),
          enrolled: false,
        );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              pinned: true,
              expandedHeight: 260,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(c.title),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF667EEA),
                            Color(0xFF764BA2),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 24,
                      left: 24,
                      right: 24,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.white,
                            child: Text(c.teacherName.characters.first),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Professeur',
                                  style: TextStyle(color: Colors.white70)),
                              Text(c.teacherName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Aperçu'),
                  Tab(text: 'Leçons'),
                  Tab(text: 'Avis'),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _OverviewSection(course: c),
              _LessonsSection(course: c),
              const _ReviewsSection(),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16),
          child: ModernButton(
            label: c.enrolled ? 'Continuer' : 'S’inscrire & démarrer',
            icon: c.enrolled ? LucideIcons.play : LucideIcons.check,
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.session,
              arguments: c,
            ),
          ),
        ),
      ),
    );
  }
}

class _OverviewSection extends StatelessWidget {
  const _OverviewSection({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          course.description,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          children: const [
            _InfoChip(icon: LucideIcons.clock, label: '3h 45'),
            _InfoChip(icon: LucideIcons.sparkles, label: 'Intermédiaire'),
            _InfoChip(icon: LucideIcons.languages, label: 'FR/EN'),
          ],
        ),
        const SizedBox(height: 24),
        Text('Objectifs',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        ...[
          'Comprendre les émotions clés en session d’apprentissage.',
          'Activer la caméra émotionnelle avec consentement éclairé.',
          'Analyser ses propres signaux et recevoir des recommandations.',
        ].map(
          (item) => ListTile(
            leading: const Icon(LucideIcons.checkCircle2, color: AppPalette.primaryStart),
            title: Text(item),
          ),
        ),
      ],
    );
  }
}

class _LessonsSection extends StatelessWidget {
  const _LessonsSection({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final lessons = List.generate(
      6,
      (index) => 'Leçon ${index + 1} - Module émotions',
    );

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final locked = index > 2 && !course.enrolled;
        return ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          tileColor: Colors.white,
          leading: CircleAvatar(
            backgroundColor: AppPalette.background,
            child: Icon(
              locked ? LucideIcons.lock : LucideIcons.playCircle,
              color: AppPalette.primaryStart,
            ),
          ),
          title: Text(lessons[index]),
          subtitle: const Text('Vidéo • Quiz • Caméra'),
          trailing: locked
              ? const Icon(LucideIcons.lock)
              : const Icon(LucideIcons.chevronRight),
          onTap: locked
              ? null
              : () => Navigator.pushNamed(
                    context,
                    AppRoutes.session,
                    arguments: course,
                  ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: lessons.length,
    );
  }
}

class _ReviewsSection extends StatelessWidget {
  const _ReviewsSection();

  @override
  Widget build(BuildContext context) {
    final reviews = List.generate(
      3,
      (index) => _Review(
        author: 'Étudiant ${index + 1}',
        comment:
            'Analyse émotionnelle super utile pour garder la motivation.',
        rating: 4 + index % 2,
      ),
    );

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        final review = reviews[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Text(review.author.substring(0, 1)),
            ),
            title: Text(review.author),
            subtitle: Text(review.comment),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                review.rating,
                (_) => const Icon(Icons.star, color: Colors.amber, size: 18),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      backgroundColor: Colors.white,
    );
  }
}

class _Review {
  const _Review({
    required this.author,
    required this.comment,
    required this.rating,
  });

  final String author;
  final String comment;
  final int rating;
}

