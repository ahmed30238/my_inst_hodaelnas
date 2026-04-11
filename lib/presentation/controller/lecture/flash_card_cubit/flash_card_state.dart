sealed class FlashcardState {
  const FlashcardState();
}

final class FlashcardInitial extends FlashcardState {
  const FlashcardInitial();
}

final class FlashcardLoading extends FlashcardState {
  const FlashcardLoading();
}

final class FlashcardLoaded extends FlashcardState {
  final List<FlashcardItem> cards;
  final int currentIndex;

  const FlashcardLoaded({
    required this.cards,
    required this.currentIndex,
  });

  String get currentQuestion => cards[currentIndex].question;
  String get currentAnswer => cards[currentIndex].answer;
  int get totalCards => cards.length;
  bool get canGoNext => currentIndex < cards.length - 1;
  bool get canGoPrevious => currentIndex > 0;

  FlashcardLoaded copyWith({
    List<FlashcardItem>? cards,
    int? currentIndex,
  }) {
    return FlashcardLoaded(
      cards: cards ?? this.cards,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}

final class FlashcardEmpty extends FlashcardState {
  const FlashcardEmpty();
}

final class FlashcardError extends FlashcardState {
  final String message;

  const FlashcardError(this.message);
}

class FlashcardItem {
  final int id;
  final String question;
  final String answer;

  const FlashcardItem({
    required this.id,
    required this.question,
    required this.answer,
  });

  factory FlashcardItem.fromMap(Map<String, String> map, int id) {
    return FlashcardItem(
      id: id,
      question: map['question'] ?? '',
      answer: map['answer'] ?? '',
    );
  }

  factory FlashcardItem.fromEntity(dynamic question) {
    return FlashcardItem(
      id: question.id,
      question: question.question,
      answer: question.answer,
    );
  }
}