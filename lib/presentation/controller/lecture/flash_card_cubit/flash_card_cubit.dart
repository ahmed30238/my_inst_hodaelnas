import 'package:flutter_bloc/flutter_bloc.dart';
import 'flash_card_state.dart';

class FlashcardCubit extends Cubit<FlashcardState> {
  FlashcardCubit() : super(const FlashcardInitial());

  static FlashcardCubit get(context) => BlocProvider.of<FlashcardCubit>(context);

  void initializeCards(List<Map<String, String>> cardsList) {
    if (cardsList.isEmpty) {
      emit(const FlashcardEmpty());
      return;
    }

    final cards = cardsList.asMap().entries.map((entry) {
      return FlashcardItem.fromMap(entry.value, entry.key);
    }).toList();

    emit(FlashcardLoaded(cards: cards, currentIndex: 0));
  }

  void initializeFromEntity(List questions) {
    if (questions.isEmpty) {
      emit(const FlashcardEmpty());
      return;
    }

    final cards = questions.map((q) => FlashcardItem.fromEntity(q)).toList();
    emit(FlashcardLoaded(cards: cards.cast<FlashcardItem>(), currentIndex: 0));
  }

  void nextCard() {
    final currentState = state;
    if (currentState is FlashcardLoaded && currentState.canGoNext) {
      emit(currentState.copyWith(currentIndex: currentState.currentIndex + 1));
    }
  }

  void previousCard() {
    final currentState = state;
    if (currentState is FlashcardLoaded && currentState.canGoPrevious) {
      emit(currentState.copyWith(currentIndex: currentState.currentIndex - 1));
    }
  }

  void goToCard(int index) {
    final currentState = state;
    if (currentState is FlashcardLoaded) {
      if (index >= 0 && index < currentState.totalCards) {
        emit(currentState.copyWith(currentIndex: index));
      }
    }
  }

  void reset() {
    emit(const FlashcardInitial());
  }
}