class Question {
  final String id;
  final String question;
  final List<Answer> answers;
  final String category;

  Question({
    required this.id,
    required this.question,
    required this.answers,
    required this.category,
  });
}

class Answer {
  final String text;
  final String value;
  final String? emoji;

  Answer({
    required this.text,
    required this.value,
    this.emoji,
  });
}