# quiz-app

A Flutter quiz with three screens: Start, Questions and Results.

## Run

```
flutter pub get
flutter run
```

## Structure

```
lib/
├── data/questions.dart          # list of questions
├── models/answer_button.dart    # answer button widget
├── models/quiz_question.dart    # question model and answer shuffling
├── main.dart
├── quiz.dart                    # state and screen switching
├── start_screen.dart
├── questions_screen.dart
├── results_screen.dart
└── questions_summary.dart
```
