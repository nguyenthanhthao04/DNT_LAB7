import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:destini/main.dart';
import 'package:destini/story_brain.dart';

void main() {
  group('StoryBrain', () {
    test('Đi theo nextStory1/nextStory2 tới đoạn kết và quay lại từ đầu', () {
      final brain = StoryBrain();
      final start = brain.getStory();
      expect(brain.buttonShouldBeVisible(), isTrue);

      brain.nextStory(1); // đi về phía đốm sáng
      brain.nextStory(1); // mở rương -> kết thúc
      expect(brain.getChoice1(), 'Bắt đầu lại');
      expect(brain.buttonShouldBeVisible(), isFalse);

      brain.nextStory(1); // bắt đầu lại
      expect(brain.getStory(), start);
    });

    test('Mọi nhánh đều tới được một đoạn kết', () {
      for (final path in [
        [1, 1],
        [1, 2],
        [2, 1],
        [2, 2],
      ]) {
        final brain = StoryBrain();
        path.forEach(brain.nextStory);
        expect(brain.buttonShouldBeVisible(), isFalse, reason: '$path');
      }
    });
  });

  testWidgets('Giao diện: hai nút lúc đầu, chỉ còn nút "Bắt đầu lại" ở cuối',
      (tester) async {
    await tester.pumpWidget(const Destini());
    final brain = StoryBrain();

    expect(find.text(brain.getStory()), findsOneWidget);
    expect(find.text(brain.getChoice1()), findsOneWidget);
    expect(find.text(brain.getChoice2()), findsOneWidget);

    await tester.tap(find.text(brain.getChoice2())); // lần theo tiếng chuông
    await tester.pump();
    brain.nextStory(2);
    expect(find.text(brain.getStory()), findsOneWidget);

    await tester.tap(find.text(brain.getChoice1())); // bước lên cầu -> kết
    await tester.pump();
    brain.nextStory(1);
    expect(find.text(brain.getStory()), findsOneWidget);
    expect(find.text('Bắt đầu lại'), findsOneWidget);
    expect(find.byType(TextButton).hitTestable(), findsOneWidget);

    await tester.tap(find.text('Bắt đầu lại'));
    await tester.pump();
    expect(find.text(StoryBrain().getStory()), findsOneWidget);
    expect(find.byType(TextButton).hitTestable(), findsNWidgets(2));
  });
}
