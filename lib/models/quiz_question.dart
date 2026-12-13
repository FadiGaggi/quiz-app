class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;

  /// The first answer is always the correct one.
  final List<String> answers;

  String get correctAnswer => answers.first;

  /// Returns a shuffled copy, so the original order stays untouched.
  List<String> getShuffledAnswers() => List.of(answers)..shuffle();
}
