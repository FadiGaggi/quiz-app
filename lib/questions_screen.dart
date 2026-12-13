import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/answer_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  final ValueChanged<String> onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int _questionIndex = 0;

  /// Shuffled once per question, so a rebuild does not reorder the buttons.
  late List<String> _answers = questions.first.getShuffledAnswers();

  void _answerQuestion(int questionIndex, String answer) {
    // A second tap can arrive before the screen redraws; ignore it.
    if (questionIndex != _questionIndex) return;

    widget.onSelectAnswer(answer);

    // After the last answer the parent switches to the results screen.
    if (_questionIndex < questions.length - 1) {
      setState(() {
        _questionIndex++;
        _answers = questions[_questionIndex].getShuffledAnswers();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final shownIndex = _questionIndex;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${_questionIndex + 1} of ${questions.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 12),
            Text(
              questions[_questionIndex].text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ..._answers.map(
              (answer) => AnswerButton(
                answerText: answer,
                onTap: () => _answerQuestion(shownIndex, answer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
