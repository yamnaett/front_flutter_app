import 'package:flutter/material.dart';

import 'core/constants.dart';
import 'core/routes/fade_slide_route.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/signup_page.dart';
import 'features/courses/domain/course_model.dart';
import 'features/courses/presentation/course_detail_page.dart';
import 'features/courses/presentation/courses_page.dart';
import 'features/history/presentation/history_page.dart';
import 'features/home/presentation/professor_home_page.dart';
import 'features/home/presentation/student_home_page.dart';
import 'features/session/presentation/session_page.dart';
import 'features/settings/presentation/manage_courses_page.dart';
import 'features/settings/presentation/professor_dashboard_page.dart';
import 'features/settings/presentation/settings_page.dart';
import 'features/shared/error_page.dart';

class AppRouter {
  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return _route(const LoginPage(), settings);
      case AppRoutes.signup:
        return _route(const SignupPage(), settings);
      case AppRoutes.studentHome:
        return _route(const StudentHomePage(), settings);
      case AppRoutes.professorHome:
        return _route(const ProfessorHomePage(), settings);
      case AppRoutes.courses:
        return _route(const CoursesPage(), settings);
      case AppRoutes.courseDetail:
        final course = settings.arguments as Course?;
        return _route(CourseDetailPage(course: course), settings);
      case AppRoutes.lesson:
        final course = settings.arguments as Course?;
        return _route(SessionPage(activeCourse: course), settings);
      case AppRoutes.history:
        return _route(const HistoryPage(), settings);
      case AppRoutes.session:
        final course = settings.arguments as Course?;
        return _route(SessionPage(activeCourse: course), settings);
      case AppRoutes.settings:
        return _route(const SettingsPage(), settings);
      case AppRoutes.manageCourses:
        return _route(const ManageCoursesPage(), settings);
      case AppRoutes.professorDashboard:
        return _route(const ProfessorDashboardPage(), settings);
      default:
        return _route(ErrorPage(
          message: 'Route inconnue: ${settings.name}',
        ), settings);
    }
  }

  Route<dynamic> _route(Widget child, RouteSettings settings) =>
      FadeSlideRoute(page: child, settings: settings);
}

