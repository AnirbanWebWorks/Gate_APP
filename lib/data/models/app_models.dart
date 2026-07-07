import 'dart:convert';

import 'package:flutter/material.dart';

enum SubjectStatus { notStarted, learning, practicing, mastered }

enum TaskPriority { low, medium, high }

enum StudyModule {
  pomodoro,
  notes,
  formulas,
  pyq,
  doubts,
  flashcards,
  habits,
  calendar,
}

class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.targetYear,
    required this.branch,
    required this.dailyStudyGoal,
    required this.wakeUpTime,
    required this.sleepTime,
    required this.preferredStudyHours,
    required this.examDate,
    this.photoUrl,
    this.isEmailVerified = false,
  });

  final String name;
  final String email;
  final String targetYear;
  final String branch;
  final double dailyStudyGoal;
  final String wakeUpTime;
  final String sleepTime;
  final double preferredStudyHours;
  final DateTime examDate;
  final String? photoUrl;
  final bool isEmailVerified;

  UserProfile copyWith({
    String? name,
    String? email,
    String? targetYear,
    String? branch,
    double? dailyStudyGoal,
    String? wakeUpTime,
    String? sleepTime,
    double? preferredStudyHours,
    DateTime? examDate,
    String? photoUrl,
    bool? isEmailVerified,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      targetYear: targetYear ?? this.targetYear,
      branch: branch ?? this.branch,
      dailyStudyGoal: dailyStudyGoal ?? this.dailyStudyGoal,
      wakeUpTime: wakeUpTime ?? this.wakeUpTime,
      sleepTime: sleepTime ?? this.sleepTime,
      preferredStudyHours: preferredStudyHours ?? this.preferredStudyHours,
      examDate: examDate ?? this.examDate,
      photoUrl: photoUrl ?? this.photoUrl,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'targetYear': targetYear,
        'branch': branch,
        'dailyStudyGoal': dailyStudyGoal,
        'wakeUpTime': wakeUpTime,
        'sleepTime': sleepTime,
        'preferredStudyHours': preferredStudyHours,
        'examDate': examDate.toIso8601String(),
        'photoUrl': photoUrl,
        'isEmailVerified': isEmailVerified,
      };

  factory UserProfile.fromMap(Map<String, dynamic> map) => UserProfile(
        name: map['name'] as String,
        email: map['email'] as String,
        targetYear: map['targetYear'] as String,
        branch: map['branch'] as String,
        dailyStudyGoal: (map['dailyStudyGoal'] as num).toDouble(),
        wakeUpTime: map['wakeUpTime'] as String,
        sleepTime: map['sleepTime'] as String,
        preferredStudyHours: (map['preferredStudyHours'] as num).toDouble(),
        examDate: DateTime.parse(map['examDate'] as String),
        photoUrl: map['photoUrl'] as String?,
        isEmailVerified: map['isEmailVerified'] as bool? ?? false,
      );
}

class SubjectProgress {
  const SubjectProgress({
    required this.subject,
    required this.topics,
    required this.subtopics,
    required this.status,
    required this.completion,
    required this.remainingHours,
  });

  final String subject;
  final List<String> topics;
  final List<String> subtopics;
  final SubjectStatus status;
  final double completion;
  final double remainingHours;

  SubjectProgress copyWith({
    String? subject,
    List<String>? topics,
    List<String>? subtopics,
    SubjectStatus? status,
    double? completion,
    double? remainingHours,
  }) {
    return SubjectProgress(
      subject: subject ?? this.subject,
      topics: topics ?? this.topics,
      subtopics: subtopics ?? this.subtopics,
      status: status ?? this.status,
      completion: completion ?? this.completion,
      remainingHours: remainingHours ?? this.remainingHours,
    );
  }

  Map<String, dynamic> toMap() => {
        'subject': subject,
        'topics': topics,
        'subtopics': subtopics,
        'status': status.name,
        'completion': completion,
        'remainingHours': remainingHours,
      };

  factory SubjectProgress.fromMap(Map<String, dynamic> map) => SubjectProgress(
        subject: map['subject'] as String,
        topics: List<String>.from(map['topics'] as List<dynamic>),
        subtopics: List<String>.from(map['subtopics'] as List<dynamic>),
        status: SubjectStatus.values.firstWhere((item) => item.name == map['status']),
        completion: (map['completion'] as num).toDouble(),
        remainingHours: (map['remainingHours'] as num).toDouble(),
      );
}

class StudyTask {
  const StudyTask({
    required this.id,
    required this.title,
    required this.deadline,
    required this.priority,
    required this.completed,
    required this.recurring,
    required this.category,
  });

  final String id;
  final String title;
  final DateTime deadline;
  final TaskPriority priority;
  final bool completed;
  final bool recurring;
  final String category;

  StudyTask copyWith({
    String? id,
    String? title,
    DateTime? deadline,
    TaskPriority? priority,
    bool? completed,
    bool? recurring,
    String? category,
  }) {
    return StudyTask(
      id: id ?? this.id,
      title: title ?? this.title,
      deadline: deadline ?? this.deadline,
      priority: priority ?? this.priority,
      completed: completed ?? this.completed,
      recurring: recurring ?? this.recurring,
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'deadline': deadline.toIso8601String(),
        'priority': priority.name,
        'completed': completed,
        'recurring': recurring,
        'category': category,
      };

  factory StudyTask.fromMap(Map<String, dynamic> map) => StudyTask(
        id: map['id'] as String,
        title: map['title'] as String,
        deadline: DateTime.parse(map['deadline'] as String),
        priority: TaskPriority.values.firstWhere((item) => item.name == map['priority']),
        completed: map['completed'] as bool,
        recurring: map['recurring'] as bool,
        category: map['category'] as String,
      );
}

class RevisionItem {
  const RevisionItem({
    required this.id,
    required this.subject,
    required this.topic,
    required this.nextRevision,
    required this.intervalDays,
  });

  final String id;
  final String subject;
  final String topic;
  final DateTime nextRevision;
  final int intervalDays;

  RevisionItem copyWith({
    String? id,
    String? subject,
    String? topic,
    DateTime? nextRevision,
    int? intervalDays,
  }) {
    return RevisionItem(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      topic: topic ?? this.topic,
      nextRevision: nextRevision ?? this.nextRevision,
      intervalDays: intervalDays ?? this.intervalDays,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'subject': subject,
        'topic': topic,
        'nextRevision': nextRevision.toIso8601String(),
        'intervalDays': intervalDays,
      };

  factory RevisionItem.fromMap(Map<String, dynamic> map) => RevisionItem(
        id: map['id'] as String,
        subject: map['subject'] as String,
        topic: map['topic'] as String,
        nextRevision: DateTime.parse(map['nextRevision'] as String),
        intervalDays: map['intervalDays'] as int,
      );
}

class StudyNote {
  const StudyNote({
    required this.id,
    required this.subject,
    required this.title,
    required this.content,
    required this.tags,
    required this.isFavorite,
  });

  final String id;
  final String subject;
  final String title;
  final String content;
  final List<String> tags;
  final bool isFavorite;

  StudyNote copyWith({
    String? id,
    String? subject,
    String? title,
    String? content,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return StudyNote(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      title: title ?? this.title,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'subject': subject,
        'title': title,
        'content': content,
        'tags': tags,
        'isFavorite': isFavorite,
      };

  factory StudyNote.fromMap(Map<String, dynamic> map) => StudyNote(
        id: map['id'] as String,
        subject: map['subject'] as String,
        title: map['title'] as String,
        content: map['content'] as String,
        tags: List<String>.from(map['tags'] as List<dynamic>),
        isFavorite: map['isFavorite'] as bool,
      );
}

class FlashcardItem {
  const FlashcardItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
    required this.bookmarked,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
  final bool bookmarked;

  FlashcardItem copyWith({
    String? id,
    String? category,
    String? question,
    String? answer,
    bool? bookmarked,
  }) {
    return FlashcardItem(
      id: id ?? this.id,
      category: category ?? this.category,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      bookmarked: bookmarked ?? this.bookmarked,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'category': category,
        'question': question,
        'answer': answer,
        'bookmarked': bookmarked,
      };

  factory FlashcardItem.fromMap(Map<String, dynamic> map) => FlashcardItem(
        id: map['id'] as String,
        category: map['category'] as String,
        question: map['question'] as String,
        answer: map['answer'] as String,
        bookmarked: map['bookmarked'] as bool,
      );
}

class HabitEntry {
  const HabitEntry({
    required this.name,
    required this.target,
    required this.progress,
    required this.unit,
  });

  final String name;
  final double target;
  final double progress;
  final String unit;

  HabitEntry copyWith({
    String? name,
    double? target,
    double? progress,
    String? unit,
  }) {
    return HabitEntry(
      name: name ?? this.name,
      target: target ?? this.target,
      progress: progress ?? this.progress,
      unit: unit ?? this.unit,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'target': target,
        'progress': progress,
        'unit': unit,
      };

  factory HabitEntry.fromMap(Map<String, dynamic> map) => HabitEntry(
        name: map['name'] as String,
        target: (map['target'] as num).toDouble(),
        progress: (map['progress'] as num).toDouble(),
        unit: map['unit'] as String,
      );
}

class MockTestResult {
  const MockTestResult({
    required this.title,
    required this.score,
    required this.accuracy,
    required this.negativeMarks,
    required this.timeAnalysis,
    required this.weakAreas,
    required this.rankPrediction,
  });

  final String title;
  final double score;
  final double accuracy;
  final double negativeMarks;
  final String timeAnalysis;
  final List<String> weakAreas;
  final int rankPrediction;

  Map<String, dynamic> toMap() => {
        'title': title,
        'score': score,
        'accuracy': accuracy,
        'negativeMarks': negativeMarks,
        'timeAnalysis': timeAnalysis,
        'weakAreas': weakAreas,
        'rankPrediction': rankPrediction,
      };

  factory MockTestResult.fromMap(Map<String, dynamic> map) => MockTestResult(
        title: map['title'] as String,
        score: (map['score'] as num).toDouble(),
        accuracy: (map['accuracy'] as num).toDouble(),
        negativeMarks: (map['negativeMarks'] as num).toDouble(),
        timeAnalysis: map['timeAnalysis'] as String,
        weakAreas: List<String>.from(map['weakAreas'] as List<dynamic>),
        rankPrediction: map['rankPrediction'] as int,
      );
}

class FocusSession {
  const FocusSession({
    required this.label,
    required this.minutes,
    required this.completedCount,
  });

  final String label;
  final int minutes;
  final int completedCount;

  Map<String, dynamic> toMap() => {
        'label': label,
        'minutes': minutes,
        'completedCount': completedCount,
      };

  factory FocusSession.fromMap(Map<String, dynamic> map) => FocusSession(
        label: map['label'] as String,
        minutes: map['minutes'] as int,
        completedCount: map['completedCount'] as int,
      );
}

class ActivityLog {
  const ActivityLog({
    required this.title,
    required this.time,
  });

  final String title;
  final DateTime time;

  Map<String, dynamic> toMap() => {
        'title': title,
        'time': time.toIso8601String(),
      };

  factory ActivityLog.fromMap(Map<String, dynamic> map) => ActivityLog(
        title: map['title'] as String,
        time: DateTime.parse(map['time'] as String),
      );
}

class AppState {
  const AppState({
    required this.isAuthenticated,
    required this.profile,
    required this.subjects,
    required this.tasks,
    required this.revisions,
    required this.notes,
    required this.flashcards,
    required this.habits,
    required this.mocks,
    required this.activities,
    required this.focusSessions,
    required this.studyHoursWeek,
    required this.mockScores,
    required this.themeMode,
    required this.quote,
  });

  final bool isAuthenticated;
  final UserProfile profile;
  final List<SubjectProgress> subjects;
  final List<StudyTask> tasks;
  final List<RevisionItem> revisions;
  final List<StudyNote> notes;
  final List<FlashcardItem> flashcards;
  final List<HabitEntry> habits;
  final List<MockTestResult> mocks;
  final List<ActivityLog> activities;
  final List<FocusSession> focusSessions;
  final List<double> studyHoursWeek;
  final List<double> mockScores;
  final ThemeMode themeMode;
  final String quote;

  AppState copyWith({
    bool? isAuthenticated,
    UserProfile? profile,
    List<SubjectProgress>? subjects,
    List<StudyTask>? tasks,
    List<RevisionItem>? revisions,
    List<StudyNote>? notes,
    List<FlashcardItem>? flashcards,
    List<HabitEntry>? habits,
    List<MockTestResult>? mocks,
    List<ActivityLog>? activities,
    List<FocusSession>? focusSessions,
    List<double>? studyHoursWeek,
    List<double>? mockScores,
    ThemeMode? themeMode,
    String? quote,
  }) {
    return AppState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      profile: profile ?? this.profile,
      subjects: subjects ?? this.subjects,
      tasks: tasks ?? this.tasks,
      revisions: revisions ?? this.revisions,
      notes: notes ?? this.notes,
      flashcards: flashcards ?? this.flashcards,
      habits: habits ?? this.habits,
      mocks: mocks ?? this.mocks,
      activities: activities ?? this.activities,
      focusSessions: focusSessions ?? this.focusSessions,
      studyHoursWeek: studyHoursWeek ?? this.studyHoursWeek,
      mockScores: mockScores ?? this.mockScores,
      themeMode: themeMode ?? this.themeMode,
      quote: quote ?? this.quote,
    );
  }

  Map<String, dynamic> toMap() => {
        'isAuthenticated': isAuthenticated,
        'profile': profile.toMap(),
        'subjects': subjects.map((item) => item.toMap()).toList(),
        'tasks': tasks.map((item) => item.toMap()).toList(),
        'revisions': revisions.map((item) => item.toMap()).toList(),
        'notes': notes.map((item) => item.toMap()).toList(),
        'flashcards': flashcards.map((item) => item.toMap()).toList(),
        'habits': habits.map((item) => item.toMap()).toList(),
        'mocks': mocks.map((item) => item.toMap()).toList(),
        'activities': activities.map((item) => item.toMap()).toList(),
        'focusSessions': focusSessions.map((item) => item.toMap()).toList(),
        'studyHoursWeek': studyHoursWeek,
        'mockScores': mockScores,
        'themeMode': themeMode.name,
        'quote': quote,
      };

  factory AppState.fromMap(Map<String, dynamic> map) => AppState(
        isAuthenticated: map['isAuthenticated'] as bool,
        profile: UserProfile.fromMap(Map<String, dynamic>.from(map['profile'] as Map)),
        subjects: (map['subjects'] as List<dynamic>)
            .map((item) => SubjectProgress.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        tasks: (map['tasks'] as List<dynamic>)
            .map((item) => StudyTask.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        revisions: (map['revisions'] as List<dynamic>)
            .map((item) => RevisionItem.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        notes: (map['notes'] as List<dynamic>)
            .map((item) => StudyNote.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        flashcards: (map['flashcards'] as List<dynamic>)
            .map((item) => FlashcardItem.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        habits: (map['habits'] as List<dynamic>)
            .map((item) => HabitEntry.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        mocks: (map['mocks'] as List<dynamic>)
            .map((item) => MockTestResult.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        activities: (map['activities'] as List<dynamic>)
            .map((item) => ActivityLog.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        focusSessions: (map['focusSessions'] as List<dynamic>)
            .map((item) => FocusSession.fromMap(Map<String, dynamic>.from(item as Map)))
            .toList(),
        studyHoursWeek: (map['studyHoursWeek'] as List<dynamic>).map((item) => (item as num).toDouble()).toList(),
        mockScores: (map['mockScores'] as List<dynamic>).map((item) => (item as num).toDouble()).toList(),
        themeMode: ThemeMode.values.firstWhere((item) => item.name == map['themeMode']),
        quote: map['quote'] as String,
      );

  String toJson() => jsonEncode(toMap());

  factory AppState.fromJson(String source) =>
      AppState.fromMap(Map<String, dynamic>.from(jsonDecode(source) as Map));
}
