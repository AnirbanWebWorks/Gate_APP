import '../../core/utils/formatters.dart';
import '../models/app_models.dart';

class StudyPlan {
  const StudyPlan({
    required this.daily,
    required this.weekly,
    required this.monthly,
    required this.revision,
    required this.mockStrategy,
    required this.suggestions,
  });

  final List<String> daily;
  final List<String> weekly;
  final List<String> monthly;
  final List<String> revision;
  final List<String> mockStrategy;
  final List<String> suggestions;
}

class DoubtResponse {
  const DoubtResponse({
    required this.concept,
    required this.formula,
    required this.solution,
    required this.alternativeMethod,
    required this.commonMistakes,
    required this.difficulty,
  });

  final String concept;
  final String formula;
  final String solution;
  final String alternativeMethod;
  final String commonMistakes;
  final String difficulty;
}

class AiPlannerService {
  const AiPlannerService();

  StudyPlan generatePlan(AppState state, {bool rescheduleMissedDay = false}) {
    final weakSubjects = state.subjects
        .where((subject) => subject.completion < 0.5)
        .map((subject) => subject.subject)
        .take(2)
        .toList();
    final strongSubjects = state.subjects
        .where((subject) => subject.completion >= 0.5)
        .map((subject) => subject.subject)
        .take(2)
        .toList();
    final examCountdown = state.profile.examDate.difference(DateTime.now()).inDays;
    final dailyGoal = state.profile.dailyStudyGoal;

    return StudyPlan(
      daily: [
        'Morning block: ${formatHours(dailyGoal * 0.35)} on ${weakSubjects.isNotEmpty ? weakSubjects.first : state.subjects.first.subject}.',
        'Afternoon block: ${formatHours(dailyGoal * 0.25)} on PYQs and error-log review.',
        'Evening block: ${formatHours(dailyGoal * 0.4)} split between revision and mock corrections.',
      ],
      weekly: [
        '2 deep-work sessions for ${weakSubjects.join(' and ')}.',
        '1 mixed mock test with post-analysis and mistake tagging.',
        '1 light catch-up buffer on Sunday${rescheduleMissedDay ? ' to recover missed tasks' : ''}.',
      ],
      monthly: [
        'Close one low-completion subject every 4 weeks.',
        'Complete at least ${state.subjects.length * 12} high-quality PYQs this month.',
        'Review rank trend after every second full-length mock.',
      ],
      revision: [
        'Follow 1-3-7-15-30 day spaced repetition for formulas and tricky concepts.',
        'Move mastered topics into a low-frequency 60-90 day revision lane.',
      ],
      mockStrategy: [
        'Sectionals for ${strongSubjects.isNotEmpty ? strongSubjects.first : state.subjects.first.subject} midweek.',
        'Full mock every 10 days until the last ${examCountdown > 70 ? '70' : examCountdown} days, then weekly.',
      ],
      suggestions: [
        'Current projection improves fastest if you raise ${weakSubjects.isNotEmpty ? weakSubjects.first : 'your weakest subject'} by 15-20%.',
        'Protect sleep: your ideal study rhythm is ${state.profile.wakeUpTime} to ${state.profile.sleepTime}.',
      ],
    );
  }

  DoubtResponse solveDoubt(String prompt) {
    final normalized = prompt.toLowerCase();
    final difficulty = normalized.contains('derive') || normalized.contains('proof') ? 'Hard' : 'Medium';
    return DoubtResponse(
      concept: 'Break the doubt into definition, governing rule, and the scenario where it applies.',
      formula: 'Start from the base relation, isolate the asked quantity, then check units and limiting cases.',
      solution: 'Read the question, identify givens, write the canonical equation, substitute carefully, and verify the final sign or dimension.',
      alternativeMethod: 'If algebra feels long, try elimination, symmetry, or a graph/table interpretation to cross-check.',
      commonMistakes: 'Students usually mix sign conventions, forget assumptions, or apply the correct formula to the wrong regime.',
      difficulty: difficulty,
    );
  }
}
