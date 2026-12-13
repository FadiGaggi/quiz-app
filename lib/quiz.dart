import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/start_screen.dart';

enum QuizScreen { start, questions, results }

/// Root widget: holds the selected answers and decides which screen is shown.
class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  final List<String> _selectedAnswers = [];
  QuizScreen _activeScreen = QuizScreen.start;

  void _startQuiz() {
    setState(() {
      _selectedAnswers.clear();
      _activeScreen = QuizScreen.questions;
    });
  }

  void _chooseAnswer(String answer) {
    // Ignores a second tap on the last question.
    if (_activeScreen != QuizScreen.questions) return;

    setState(() {
      _selectedAnswers.add(answer);
      if (_selectedAnswers.length == questions.length) {
        _activeScreen = QuizScreen.results;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = switch (_activeScreen) {
      QuizScreen.start => StartScreen(onStart: _startQuiz),
      QuizScreen.questions => QuestionsScreen(onSelectAnswer: _chooseAnswer),
      QuizScreen.results => ResultsScreen(
        chosenAnswers: _selectedAnswers,
        onRestart: _startQuiz,
      ),
    };

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'quiz-app',
      home: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 78, 13, 151),
                Color.fromARGB(255, 107, 15, 168),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(child: screen),
        ),
      ),
    );
  }
}
