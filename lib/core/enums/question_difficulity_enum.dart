enum QuestionDifficulityEnum {
  veryEasy,
  easy,
  medium,
  hard,
  veryHard,
}

extension QuestionDifficulityEnumExtension on QuestionDifficulityEnum {
  String get requestValue {
    return switch (this) {
      QuestionDifficulityEnum.veryEasy => "very_easy",
      QuestionDifficulityEnum.easy => "easy",
      QuestionDifficulityEnum.medium => "medium",
      QuestionDifficulityEnum.hard => "hard",
      QuestionDifficulityEnum.veryHard => "very_hard"
    };
  }

  String get title {
    return switch (this) {
      QuestionDifficulityEnum.veryEasy => "سهل جدا",
      QuestionDifficulityEnum.easy => "سهل",
      QuestionDifficulityEnum.medium => "متوسط",
      QuestionDifficulityEnum.hard => "صعب",
      QuestionDifficulityEnum.veryHard => "صعب جدا",
    };
  }
}
