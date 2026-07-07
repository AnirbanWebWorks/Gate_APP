# GATE Companion AI

GATE Companion AI is an offline-first Flutter study companion for GATE aspirants. It ships with a modular Material 3 UI, Riverpod state management, a clean repository-driven architecture, AI-assisted planning, analytics, revision tracking, flashcards, notes, PYQ organization, habit tracking, and a production-shaped Firebase bootstrap.

## Highlights

- Email/password and Google-ready authentication flow
- Personalized profile with study goals, branch, and exam timeline
- Dashboard with streaks, countdown, charts, progress, activity feed, and AI suggestions
- GATE syllabus tracker with topic status and completion progress
- AI study planner with daily, weekly, monthly, revision, and mock strategies
- Task manager with priorities, recurring tasks, and reorderable execution flow
- Smart revision scheduling using spaced repetition intervals
- Notes, formulas, PYQs, flashcards, doubts, mock analysis, habits, pomodoro, calendar, and settings
- Offline persistence with `SharedPreferences` and graceful Firebase fallback

## Project Structure

```text
lib/
  app/
  core/
  data/
  features/
```

## Getting Started

1. Install Flutter stable and Android Studio.
2. From the project root, run:

```bash
flutter pub get
flutter run
```

## Firebase Setup

This app includes a safe Firebase bootstrap. To enable live Firebase features:

1. Run `flutterfire configure`
2. Add `google-services.json` to `android/app/`
3. Add `GoogleService-Info.plist` to `ios/Runner/`
4. Enable Authentication, Firestore, Storage, Analytics, Crashlytics, and Cloud Messaging in Firebase Console

The app still runs locally even before Firebase is configured.

## AI Setup

The included planner and doubt flows are heuristics-first so the app is usable offline. You can replace `AiPlannerService` with OpenAI or Gemini-backed requests when you are ready to add a secure backend or API gateway.

## Verification

The environment used to generate this project did not have `flutter` available on `PATH`, so automated `flutter analyze` and `flutter test` could not be executed here. Once Flutter is installed, run:

```bash
flutter pub get
flutter analyze
flutter test
```
