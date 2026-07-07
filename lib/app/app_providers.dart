import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/gate_data.dart';
import '../data/models/app_models.dart';
import '../data/repositories/app_repository.dart';
import '../data/services/ai_planner_service.dart';
import '../data/services/local_store_service.dart';

final repositoryProvider = Provider<AppRepository>((ref) {
  return AppRepository(const LocalStoreService());
});

final aiPlannerProvider = Provider<AiPlannerService>((ref) {
  return const AiPlannerService();
});

final appControllerProvider = StateNotifierProvider<AppController, AsyncValue<AppState>>((ref) {
  final repository = ref.watch(repositoryProvider);
  return AppController(repository)..load();
});

final dashboardMetricsProvider = Provider<DashboardMetrics?>((ref) {
  final state = ref.watch(appControllerProvider).valueOrNull;
  if (state == null) {
    return null;
  }
  final completedTasks = state.tasks.where((task) => task.completed).length;
  final dueRevisions = state.revisions.where((item) => !item.nextRevision.isAfter(DateTime.now())).length;
  final avgCompletion = state.subjects.fold<double>(0, (sum, item) => sum + item.completion) / state.subjects.length;
  final streak = state.activities.length + completedTasks;
  return DashboardMetrics(
    todayHours: state.studyHoursWeek.last,
    todayGoal: state.profile.dailyStudyGoal,
    streak: streak,
    progress: avgCompletion,
    pendingTasks: state.tasks.length - completedTasks,
    dueRevisions: dueRevisions,
    examCountdown: state.profile.examDate.difference(DateTime.now()).inDays,
  );
});

class DashboardMetrics {
  const DashboardMetrics({
    required this.todayHours,
    required this.todayGoal,
    required this.streak,
    required this.progress,
    required this.pendingTasks,
    required this.dueRevisions,
    required this.examCountdown,
  });

  final double todayHours;
  final double todayGoal;
  final int streak;
  final double progress;
  final int pendingTasks;
  final int dueRevisions;
  final int examCountdown;
}

class AppController extends StateNotifier<AsyncValue<AppState>> {
  AppController(this._repository) : super(const AsyncValue.loading());

  final AppRepository _repository;

  Future<void> load() async {
    final data = await _repository.load();
    state = AsyncValue.data(data);
  }

  Future<void> _commit(AppState updated) async {
    state = AsyncValue.data(updated);
    await _repository.save(updated);
  }

  Future<void> signIn({
    required String name,
    required String email,
    required String branch,
  }) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final subjects = GateData.syllabusByBranch[branch] ?? GateData.syllabusByBranch['CS']!;
    await _commit(
      current.copyWith(
        isAuthenticated: true,
        profile: current.profile.copyWith(
          name: name,
          email: email,
          branch: branch,
        ),
        subjects: subjects,
        quote: GateData.motivationalQuotes[(DateTime.now().day - 1) % GateData.motivationalQuotes.length],
      ),
    );
  }

  Future<void> logout() async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    await _commit(current.copyWith(isAuthenticated: false));
  }

  Future<void> updateTheme(ThemeMode mode) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    await _commit(current.copyWith(themeMode: mode));
  }

  Future<void> updateProfile(UserProfile profile) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    await _commit(current.copyWith(profile: profile));
  }

  Future<void> toggleTask(String id) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final tasks = current.tasks
        .map((task) => task.id == id ? task.copyWith(completed: !task.completed) : task)
        .toList();
    await _commit(
      current.copyWith(
        tasks: tasks,
        activities: [
          ActivityLog(title: 'Updated task completion status', time: DateTime.now()),
          ...current.activities,
        ],
      ),
    );
  }

  Future<void> addTask(String title, TaskPriority priority) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final task = StudyTask(
      id: 'task-${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      deadline: DateTime.now().add(const Duration(days: 1)),
      priority: priority,
      completed: false,
      recurring: false,
      category: 'Custom',
    );
    await _commit(current.copyWith(tasks: [task, ...current.tasks]));
  }

  Future<void> reorderTasks(int oldIndex, int newIndex) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final items = [...current.tasks];
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final task = items.removeAt(oldIndex);
    items.insert(newIndex, task);
    await _commit(current.copyWith(tasks: items));
  }

  Future<void> updateSubjectStatus(String subject, SubjectStatus status) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final subjects = current.subjects.map((item) {
      if (item.subject != subject) {
        return item;
      }
      final nextCompletion = switch (status) {
        SubjectStatus.notStarted => 0.15,
        SubjectStatus.learning => 0.4,
        SubjectStatus.practicing => 0.7,
        SubjectStatus.mastered => 1.0,
      };
      return item.copyWith(
        status: status,
        completion: nextCompletion,
        remainingHours: (1 - nextCompletion) * 40,
      );
    }).toList();
    await _commit(current.copyWith(subjects: subjects));
  }

  Future<void> completeRevision(String id) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final spaced = [1, 3, 7, 15, 30, 60, 90];
    final revisions = current.revisions.map((item) {
      if (item.id != id) {
        return item;
      }
      final currentIndex = spaced.indexOf(item.intervalDays);
      final nextIndex = currentIndex >= spaced.length - 1 ? currentIndex : currentIndex + 1;
      final nextGap = spaced[nextIndex];
      return item.copyWith(
        intervalDays: nextGap,
        nextRevision: DateTime.now().add(Duration(days: nextGap)),
      );
    }).toList();
    await _commit(current.copyWith(revisions: revisions));
  }

  Future<void> addNote(String title, String subject, String content) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final note = StudyNote(
      id: 'note-${DateTime.now().microsecondsSinceEpoch}',
      subject: subject,
      title: title,
      content: content,
      tags: ['quick'],
      isFavorite: false,
    );
    await _commit(current.copyWith(notes: [note, ...current.notes]));
  }

  Future<void> toggleFavoriteNote(String id) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final notes = current.notes
        .map((note) => note.id == id ? note.copyWith(isFavorite: !note.isFavorite) : note)
        .toList();
    await _commit(current.copyWith(notes: notes));
  }

  Future<void> toggleFlashcardBookmark(String id) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final cards = current.flashcards
        .map((card) => card.id == id ? card.copyWith(bookmarked: !card.bookmarked) : card)
        .toList();
    await _commit(current.copyWith(flashcards: cards));
  }

  Future<void> updateHabit(String name, double progress) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final habits = current.habits
        .map((habit) => habit.name == name ? habit.copyWith(progress: progress) : habit)
        .toList();
    await _commit(current.copyWith(habits: habits));
  }

  Future<void> completePomodoro(String label) async {
    final current = state.valueOrNull;
    if (current == null) {
      return;
    }
    final sessions = current.focusSessions
        .map((item) => item.label == label
            ? FocusSession(label: item.label, minutes: item.minutes, completedCount: item.completedCount + 1)
            : item)
        .toList();
    await _commit(current.copyWith(focusSessions: sessions));
  }
}
