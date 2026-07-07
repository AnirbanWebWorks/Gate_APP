import '../../data/models/app_models.dart';

class GateData {
  static const motivationalQuotes = <String>[
    'Consistency compounds faster than intensity.',
    'Your rank is built on ordinary days done well.',
    'Revise until confidence becomes your default setting.',
    'Small focused sessions beat scattered marathon attempts.',
  ];

  static const syllabusByBranch = <String, List<SubjectProgress>>{
    'CS': [
      SubjectProgress(
        subject: 'Engineering Mathematics',
        topics: ['Linear Algebra', 'Calculus', 'Probability'],
        subtopics: ['Matrices', 'Eigenvalues', 'Bayes theorem'],
        status: SubjectStatus.learning,
        completion: 0.52,
        remainingHours: 28,
      ),
      SubjectProgress(
        subject: 'Data Structures & Algorithms',
        topics: ['Trees', 'Graphs', 'DP'],
        subtopics: ['BST', 'MST', 'Memoization'],
        status: SubjectStatus.practicing,
        completion: 0.66,
        remainingHours: 20,
      ),
      SubjectProgress(
        subject: 'Operating Systems',
        topics: ['Processes', 'Scheduling', 'Memory'],
        subtopics: ['Deadlocks', 'Paging', 'Threads'],
        status: SubjectStatus.learning,
        completion: 0.4,
        remainingHours: 24,
      ),
      SubjectProgress(
        subject: 'Computer Networks',
        topics: ['OSI', 'TCP/IP', 'Routing'],
        subtopics: ['Congestion', 'DNS', 'Subnetting'],
        status: SubjectStatus.notStarted,
        completion: 0.18,
        remainingHours: 30,
      ),
    ],
    'EC': [
      SubjectProgress(
        subject: 'Networks',
        topics: ['Circuit laws', 'Transient analysis', 'Two-port'],
        subtopics: ['Thevenin', 'Laplace', 'ABCD'],
        status: SubjectStatus.learning,
        completion: 0.48,
        remainingHours: 26,
      ),
      SubjectProgress(
        subject: 'Signals & Systems',
        topics: ['LTI', 'Transforms', 'Sampling'],
        subtopics: ['Convolution', 'Z-transform', 'Aliasing'],
        status: SubjectStatus.practicing,
        completion: 0.62,
        remainingHours: 18,
      ),
      SubjectProgress(
        subject: 'Digital Circuits',
        topics: ['Boolean algebra', 'FSM', 'Memories'],
        subtopics: ['K-map', 'Counters', 'Timing'],
        status: SubjectStatus.learning,
        completion: 0.44,
        remainingHours: 22,
      ),
      SubjectProgress(
        subject: 'Communication',
        topics: ['Analog', 'Digital', 'Noise'],
        subtopics: ['AM/FM', 'ASK/PSK', 'SNR'],
        status: SubjectStatus.notStarted,
        completion: 0.15,
        remainingHours: 32,
      ),
    ],
  };

  static List<StudyTask> defaultTasks() {
    final now = DateTime.now();
    return [
      StudyTask(
        id: 'task-1',
        title: 'Solve 20 graph theory PYQs',
        deadline: now.add(const Duration(hours: 5)),
        priority: TaskPriority.high,
        completed: false,
        recurring: false,
        category: 'PYQ',
      ),
      StudyTask(
        id: 'task-2',
        title: 'Revise modulation formulas',
        deadline: now.add(const Duration(days: 1)),
        priority: TaskPriority.medium,
        completed: false,
        recurring: true,
        category: 'Revision',
      ),
      StudyTask(
        id: 'task-3',
        title: 'Attempt sectional mock test',
        deadline: now.add(const Duration(days: 2)),
        priority: TaskPriority.high,
        completed: true,
        recurring: true,
        category: 'Mock',
      ),
    ];
  }

  static List<RevisionItem> defaultRevisions() {
    final now = DateTime.now();
    return [
      RevisionItem(
        id: 'rev-1',
        subject: 'Signals & Systems',
        topic: 'Fourier Transform properties',
        nextRevision: now,
        intervalDays: 7,
      ),
      RevisionItem(
        id: 'rev-2',
        subject: 'Algorithms',
        topic: 'Shortest path problems',
        nextRevision: now.add(const Duration(days: 1)),
        intervalDays: 15,
      ),
      RevisionItem(
        id: 'rev-3',
        subject: 'Networks',
        topic: 'Nodal analysis shortcuts',
        nextRevision: now.subtract(const Duration(hours: 2)),
        intervalDays: 3,
      ),
    ];
  }

  static List<StudyNote> defaultNotes() => const [
        StudyNote(
          id: 'note-1',
          subject: 'Operating Systems',
          title: 'Deadlock prevention cheat sheet',
          content: 'Use ordering, hold-and-wait elimination, and resource preemption examples.',
          tags: ['deadlock', 'revision'],
          isFavorite: true,
        ),
        StudyNote(
          id: 'note-2',
          subject: 'Communication',
          title: 'Noise figure summary',
          content: 'Remember Friis formula for cascaded stages and dB conversion pitfalls.',
          tags: ['formula', 'trick'],
          isFavorite: false,
        ),
      ];

  static List<FlashcardItem> defaultFlashcards() => const [
        FlashcardItem(
          id: 'flash-1',
          category: 'Maths',
          question: 'What is the rank-nullity theorem?',
          answer: 'Rank plus nullity equals the number of columns in the matrix.',
          bookmarked: true,
        ),
        FlashcardItem(
          id: 'flash-2',
          category: 'Networks',
          question: 'Condition for maximum power transfer in AC?',
          answer: 'Load impedance must be the complex conjugate of source impedance.',
          bookmarked: false,
        ),
      ];

  static List<HabitEntry> defaultHabits() => const [
        HabitEntry(name: 'Study Hours', target: 6, progress: 4.5, unit: 'hrs'),
        HabitEntry(name: 'Sleep', target: 7.5, progress: 6.8, unit: 'hrs'),
        HabitEntry(name: 'Exercise', target: 30, progress: 20, unit: 'min'),
        HabitEntry(name: 'Water Intake', target: 3, progress: 2.2, unit: 'L'),
      ];

  static List<MockTestResult> defaultMocks() => const [
        MockTestResult(
          title: 'Grand Test 05',
          score: 62.5,
          accuracy: 0.78,
          negativeMarks: 6.0,
          timeAnalysis: 'Strong first hour, dropped speed in analytical questions.',
          weakAreas: ['Network theory', 'Compiler design'],
          rankPrediction: 910,
        ),
        MockTestResult(
          title: 'Sectional Test - Maths',
          score: 34,
          accuracy: 0.84,
          negativeMarks: 2.0,
          timeAnalysis: 'Excellent pacing, revisit probability distribution questions.',
          weakAreas: ['Probability'],
          rankPrediction: 640,
        ),
      ];

  static List<ActivityLog> defaultActivities() {
    final now = DateTime.now();
    return [
      ActivityLog(title: 'Completed pomodoro streak of 3 sessions', time: now.subtract(const Duration(hours: 1))),
      ActivityLog(title: 'Marked Operating Systems module as practicing', time: now.subtract(const Duration(hours: 4))),
      ActivityLog(title: 'Scored 78% in Sectional Test - Maths', time: now.subtract(const Duration(days: 1))),
    ];
  }

  static const focusSessions = <FocusSession>[
    FocusSession(label: 'Sprint', minutes: 25, completedCount: 18),
    FocusSession(label: 'Deep Work', minutes: 50, completedCount: 11),
    FocusSession(label: 'Mock Mode', minutes: 90, completedCount: 6),
  ];

  static const weeklyHours = <double>[2.5, 3.2, 4.0, 5.1, 4.5, 6.2, 5.4];
  static const mockScores = <double>[42, 48, 55, 58, 62];

  static const moduleDescriptions = <StudyModule, String>{
    StudyModule.pomodoro: 'Run focused study sessions with breaks and track cadence.',
    StudyModule.notes: 'Capture markdown-style notes, tags, and favorites subject-wise.',
    StudyModule.formulas: 'Keep equations, tricks, and definitions in one fast-access book.',
    StudyModule.pyq: 'Track previous year questions by chapter, year, and solved status.',
    StudyModule.doubts: 'Ask concept and formula doubts with explainers and common mistakes.',
    StudyModule.flashcards: 'Review quick recall cards using spaced repetition style practice.',
    StudyModule.habits: 'Track study, sleep, hydration, and exercise consistency.',
    StudyModule.calendar: 'View revision, tests, deadlines, and study blocks on one calendar.',
  };
}
