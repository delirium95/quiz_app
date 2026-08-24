# Quick Quiz

A responsive Flutter quiz application built for the Flutter test assignment. It presents eight multiple-choice questions, animates between them, calculates the final score, and keeps previous results on the device.

## Features

- Multiple-choice quiz with immediate correct/incorrect feedback
- Automatic animated transition after each selection
- Progress bar and current-question indicator
- Final score, percentage, and answer review
- Persistent, newest-first result history using `shared_preferences`
- Personal-best summary and clear-history confirmation
- Responsive Material 3 interface for mobile and web
- Unit, persistence, and end-to-end widget tests

## Run the project

Use the current Flutter stable channel with Dart 3.3 or newer. Android, iOS,
and web runners are included.

```bash
flutter pub get
flutter run
```

To choose the browser explicitly:

```bash
flutter run -d chrome
```

An iOS build requires Flutter and Xcode on macOS.

## Verify the project

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## Project structure

```text
lib/
├── data/       # Quiz question bank
├── models/     # Question and result domain models
├── screens/    # Home, quiz, result, and history screens
├── services/   # Persistent result-history repository
├── theme/      # Colors and Material theme
└── widgets/    # Reusable visual and navigation components
android/        # Generated Android runner
ios/            # Generated iOS runner
web/            # Web runner and manifest
```
