import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/quiz.dart';

void main() {
  testWidgets('full quiz run shows the score and can restart', (tester) async {
    await tester.pumpWidget(const Quiz());

    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    for (final question in questions) {
      expect(find.text(question.text), findsOneWidget);
      await tester.ensureVisible(find.text(question.correctAnswer));
      await tester.tap(find.text(question.correctAnswer));
      await tester.pumpAndSettle();
    }

    final total = questions.length;
    expect(
      find.text('You answered $total out of $total questions correctly!'),
      findsOneWidget,
    );

    await tester.tap(find.text('Restart Quiz'));
    await tester.pumpAndSettle();
    expect(find.text(questions.first.text), findsOneWidget);
  });

  testWidgets('a double tap answers only one question', (tester) async {
    await tester.pumpWidget(const Quiz());
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    for (var i = 0; i < questions.length; i++) {
      final answer = find.text(questions[i].correctAnswer);
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.tap(answer);
      await tester.pumpAndSettle();
    }

    final total = questions.length;
    expect(
      find.text('You answered $total out of $total questions correctly!'),
      findsOneWidget,
    );
  });
}
