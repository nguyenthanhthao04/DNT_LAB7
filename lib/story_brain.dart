import 'story.dart';

/// Xử lý logic điều hướng câu chuyện và lưu trạng thái đoạn truyện hiện tại.
class StoryBrain {
  int _storyNumber = 0;

  /// Dữ liệu câu chuyện. Đoạn kết thúc chỉ có một lựa chọn "Bắt đầu lại"
  /// (choice2 rỗng) và nextStory1 = 0 để quay về đoạn đầu.
  final List<Story> _storyData = const [
    // 0
    Story(
      storyTitle:
          'Đêm cắm trại cùng nhóm bạn, đống lửa bỗng tắt phụt. Giữa rừng thông, '
          'bạn thấy một đốm sáng xanh lơ lửng ở phía xa, còn bên kia là tiếng '
          'chuông gió leng keng vọng lại.',
      choice1: 'Đi về phía đốm sáng xanh.',
      choice2: 'Lần theo tiếng chuông gió.',
      nextStory1: 1,
      nextStory2: 2,
    ),
    // 1
    Story(
      storyTitle:
          'Đốm sáng hoá ra là một bầy đom đóm vây quanh chiếc rương gỗ cũ. Trên '
          'nắp rương khắc dòng chữ: "Chỉ mở khi trăng tròn".',
      choice1: 'Mở chiếc rương ra.',
      choice2: 'Để nguyên rương và quay về trại.',
      nextStory1: 3,
      nextStory2: 4,
    ),
    // 2
    Story(
      storyTitle:
          'Tiếng chuông dẫn bạn tới một ngôi đền nhỏ bên hồ. Mặt hồ phản chiếu '
          'ánh trăng sáng rực, có chiếc cầu đá bắc ra giữa hồ.',
      choice1: 'Bước lên cầu đá.',
      choice2: 'Ngồi lại nghỉ trong đền.',
      nextStory1: 5,
      nextStory2: 4,
    ),
    // 3 - kết thúc
    Story(
      storyTitle:
          'Trong rương là tấm bản đồ cổ và chiếc la bàn bằng đồng. Nhờ nó, bạn '
          'tìm được đường tắt về trại. Cả nhóm hẹn nhau sáng mai đi tìm kho báu!',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // 4 - kết thúc
    Story(
      storyTitle:
          'Bạn ngủ thiếp đi lúc nào không hay. Khi tỉnh dậy, trời đã sáng và '
          'nhóm bạn đang gọi tên bạn ngay gần đó. Một đêm kỳ lạ đã qua.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    // 5 - kết thúc
    Story(
      storyTitle:
          'Giữa cầu, bạn ngước nhìn bầu trời đầy sao và ước một điều. Một ngôi '
          'sao băng vụt qua. Bạn trở về trại với nụ cười, tin rằng điều ước sẽ '
          'thành sự thật.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;

  String getChoice1() => _storyData[_storyNumber].choice1;

  String getChoice2() => _storyData[_storyNumber].choice2;

  /// Chuyển sang đoạn tiếp theo dựa vào lựa chọn của người dùng (1 hoặc 2).
  void nextStory(int choiceNumber) {
    final story = _storyData[_storyNumber];
    _storyNumber = choiceNumber == 1 ? story.nextStory1 : story.nextStory2;
  }

  /// Ẩn nút lựa chọn 2 khi đoạn truyện chỉ còn một lựa chọn (đoạn kết thúc).
  bool buttonShouldBeVisible() => _storyData[_storyNumber].choice2.isNotEmpty;
}
