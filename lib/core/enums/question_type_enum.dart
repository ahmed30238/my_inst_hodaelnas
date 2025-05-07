enum QuestionType {
  text,
  multipleChoice,
  trueFalse,
}

extension QuestionTypeExtension on QuestionType {
  String get requestValue {
    return switch (this) {
      QuestionType.text => 'text',
      QuestionType.multipleChoice => 'multiple_choice',
      QuestionType.trueFalse => 'true_false'
    };
  }

  String get title {
    return switch (this) {
      QuestionType.text => "سؤال مقالي",
      QuestionType.multipleChoice => "إختيار من متعدد",
      QuestionType.trueFalse => "صح و خطأ",
    };
  }
}
