import 'package:flutter/material.dart';

import '../../core/constants/gate_data.dart';
import '../models/app_models.dart';
import '../services/local_store_service.dart';

class AppRepository {
  AppRepository(this._store);

  final LocalStoreService _store;

  Future<AppState> load() async {
    final saved = await _store.loadState();
    if (saved != null && saved.isNotEmpty) {
      return AppState.fromJson(saved);
    }
    return _seedState();
  }

  Future<void> save(AppState state) => _store.saveState(state.toJson());

  AppState _seedState() {
    final subjects = GateData.syllabusByBranch['CS']!;
    return AppState(
      isAuthenticated: false,
      profile: UserProfile(
        name: 'Aspirant',
        email: 'aspirant@example.com',
        targetYear: '2027',
        branch: 'CS',
        dailyStudyGoal: 6,
        wakeUpTime: '06:30',
        sleepTime: '23:15',
        preferredStudyHours: 6.5,
        examDate: DateTime(DateTime.now().year + 1, 2, 7),
      ),
      subjects: subjects,
      tasks: GateData.defaultTasks(),
      revisions: GateData.defaultRevisions(),
      notes: GateData.defaultNotes(),
      flashcards: GateData.defaultFlashcards(),
      habits: GateData.defaultHabits(),
      mocks: GateData.defaultMocks(),
      activities: GateData.defaultActivities(),
      focusSessions: GateData.focusSessions.toList(),
      studyHoursWeek: GateData.weeklyHours.toList(),
      mockScores: GateData.mockScores.toList(),
      themeMode: ThemeMode.system,
      quote: GateData.motivationalQuotes.first,
    );
  }
}
