enum StudentStatus { successful, acceptable, failed, newQuiz }

extension StudentStatusExtension on StudentStatus {
  String get title => switch (this) {
    StudentStatus.successful => "ناجح",
    StudentStatus.acceptable => "مقبول",
    StudentStatus.failed => "راسب",
    StudentStatus.newQuiz => "جديد",
  };

  String get requestValue => name;

  String get requestValueSnake => name.replaceAllMapped(
    RegExp(r'[A-Z]'),
    (match) => '_${match.group(0)!.toLowerCase()}',
  );
}
