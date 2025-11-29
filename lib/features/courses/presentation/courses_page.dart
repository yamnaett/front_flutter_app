import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants.dart';
import '../../../core/theme.dart';
import '../../../providers/providers.dart';
import '../../../shared_widgets/course_skeleton.dart';
import '../../../shared_widgets/glass_course_card.dart';
import '../../../shared_widgets/modern_button.dart';
import '../domain/course_model.dart';

class CoursesPage extends ConsumerStatefulWidget {
  const CoursesPage({super.key});

  @override
  ConsumerState<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends ConsumerState<CoursesPage> {
  final _searchController = TextEditingController();
  final _categories = const ['Tous', 'Émotion', 'Projet', 'Communication'];
  String _selectedCategory = 'Tous';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(coursesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parcourir les cours'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.camera),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.session),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(coursesProvider),
        child: coursesAsync.when(
          data: (courses) {
            final filtered = _filterCourses(courses);
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Rechercher un cours',
                            prefixIcon: const Icon(LucideIcons.search),
                            suffixIcon: _searchController.text.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() {});
                                    },
                                  ),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 36,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _categories.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              final category = _categories[index];
                              final selected = category == _selectedCategory;
                              return ChoiceChip(
                                label: Text(category),
                                selected: selected,
                                onSelected: (_) =>
                                    setState(() => _selectedCategory = category),
                                selectedColor: AppPalette.primaryStart,
                                labelStyle: TextStyle(
                                  color: selected
                                      ? Colors.white
                                      : AppPalette.textPrimary,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: filtered.isEmpty
                      ? const SliverFillRemaining(
                          hasScrollBody: false,
                          child: _EmptyState(),
                        )
                      : SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final course = filtered[index];
                              return GlassCourseCard(
                                course: course,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  AppRoutes.courseDetail,
                                  arguments: course,
                                ),
                              );
                            },
                            childCount: filtered.length,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.8,
                          ),
                        ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
                    child: ModernButton(
                      label: 'Démarrer une session',
                      icon: LucideIcons.play,
                      onPressed: () => Navigator.pushNamed(
                        context,
                        AppRoutes.session,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
          loading: () => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 4,
            itemBuilder: (_, __) => const CourseSkeleton(),
          ),
          error: (error, _) => ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(error.toString()),
                    const SizedBox(height: 12),
                    ModernButton(
                      label: 'Réessayer',
                      onPressed: () => ref.invalidate(coursesProvider),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Course> _filterCourses(List<Course> courses) {
    return courses.where((course) {
      final matchesSearch = course.title
          .toLowerCase()
          .contains(_searchController.text.toLowerCase());
      final matchesCategory = _selectedCategory == 'Tous'
          ? true
          : course.description.toLowerCase().contains(
                _selectedCategory.toLowerCase(),
              );
      return matchesSearch && matchesCategory;
    }).toList();
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(LucideIcons.inbox, size: 48),
        const SizedBox(height: 12),
        Text(
          'Aucun cours ne correspond à ta recherche.',
          style: Theme.of(context).textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Essaie un autre filtre ou vérifie avec ton professeur.',
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

