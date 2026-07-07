import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/analytics/presentation/analytics_screen.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/calendar/presentation/calendar_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/doubts/presentation/doubt_solver_screen.dart';
import '../features/flashcards/presentation/flashcards_screen.dart';
import '../features/formula/presentation/formula_book_screen.dart';
import '../features/habits/presentation/habits_screen.dart';
import '../features/mock/presentation/mock_tests_screen.dart';
import '../features/notes/presentation/notes_screen.dart';
import '../features/planner/presentation/planner_screen.dart';
import '../features/pomodoro/presentation/pomodoro_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/pyq/presentation/pyq_screen.dart';
import '../features/revision/presentation/revision_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/syllabus/presentation/syllabus_screen.dart';
import '../features/tasks/presentation/tasks_screen.dart';
import '../shared/presentation/shell_screen.dart';
import 'app_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(appControllerProvider);
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final appState = notifier.valueOrNull;
      if (appState == null) {
        return null;
      }
      final isAuthRoute = state.matchedLocation == '/signin';
      if (!appState.isAuthenticated && !isAuthRoute) {
        return '/signin';
      }
      if (appState.isAuthenticated && isAuthRoute) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/signin', builder: (context, state) => const SignInScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => ShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/', builder: (context, state) => const DashboardScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/planner', builder: (context, state) => const PlannerScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/tasks', builder: (context, state) => const TasksScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/analytics', builder: (context, state) => const AnalyticsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
          ]),
        ],
      ),
      GoRoute(path: '/syllabus', builder: (context, state) => const SyllabusScreen()),
      GoRoute(path: '/revision', builder: (context, state) => const RevisionScreen()),
      GoRoute(path: '/notes', builder: (context, state) => const NotesScreen()),
      GoRoute(path: '/mocks', builder: (context, state) => const MockTestsScreen()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
      GoRoute(path: '/pomodoro', builder: (context, state) => const PomodoroScreen()),
      GoRoute(path: '/formula-book', builder: (context, state) => const FormulaBookScreen()),
      GoRoute(path: '/pyq', builder: (context, state) => const PyqScreen()),
      GoRoute(path: '/doubts', builder: (context, state) => const DoubtSolverScreen()),
      GoRoute(path: '/flashcards', builder: (context, state) => const FlashcardsScreen()),
      GoRoute(path: '/habits', builder: (context, state) => const HabitsScreen()),
      GoRoute(path: '/calendar', builder: (context, state) => const CalendarScreen()),
    ],
  );
});
