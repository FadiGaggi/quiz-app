import 'package:flutter/material.dart';

/// One answered question, as shown on the results screen.
class SummaryItem {
  const SummaryItem({
    required this.questionNumber,
    required this.question,
    required this.correctAnswer,
    required this.userAnswer,
  });

  final int questionNumber;
  final String question;
  final String correctAnswer;
  final String userAnswer;

  bool get isCorrect => userAnswer == correctAnswer;
}

class QuestionsSummary extends StatelessWidget {
  const QuestionsSummary({super.key, required this.items});

  final List<SummaryItem> items;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: [...items.map(_SummaryRow.new)]),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.item);

  final SummaryItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: item.isCorrect
                ? Colors.lightBlueAccent
                : Colors.pinkAccent,
            foregroundColor: Colors.black,
            child: Text('${item.questionNumber}'),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your answer: ${item.userAnswer}',
                  style: TextStyle(
                    color: item.isCorrect
                        ? Colors.lightBlueAccent
                        : Colors.pinkAccent.shade100,
                  ),
                ),
                Text(
                  'Correct answer: ${item.correctAnswer}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
