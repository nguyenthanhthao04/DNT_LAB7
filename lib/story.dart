/// Một đoạn truyện: nội dung, hai lựa chọn và chỉ số đoạn tiếp theo
/// tương ứng với mỗi lựa chọn.
class Story {
  const Story({
    required this.storyTitle,
    required this.choice1,
    required this.choice2,
    required this.nextStory1,
    required this.nextStory2,
  });

  final String storyTitle;
  final String choice1;
  final String choice2;

  /// Chỉ số đoạn truyện tiếp theo khi chọn choice1 / choice2.
  final int nextStory1;
  final int nextStory2;
}
