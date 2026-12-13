import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final VoidCallback onRestart;

  List<SummaryItem> get _summary => chosenAnswers.indexed.map((entry) {
    final (index, answer) = entry;
    return SummaryItem(
      questionNumber: index + 1,
      question: questions[index].text,
      correctAnswer: questions[index].correctAnswer,
      userAnswer: answer,
    );
  }).toList();

  @override
  Widget build(BuildContext context) {
    final summary = _summary;
    final correctCount = summary.where((item) => item.isCorrect).length;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            'You answered $correctCount out of ${questions.length} questions '
            'correctly!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(child: QuestionsSummary(items: summary)),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: onRestart,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.refresh),
            label: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }
}
