import 'package:flutter_bloc/flutter_bloc.dart';
import 'flash_card_state.dart';

class FlashcardCubit extends Cubit<FlashcardState> {
  FlashcardCubit() : super(FlashcardInitial());

  static FlashcardCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List<Map<String, String>> cards = [];

  // تهيئة البطاقات
  void initializeCards(List<Map<String, String>> cardsList) {
    cards = cardsList;
    currentIndex = 0;

    if (cards.isEmpty) {
      emit(FlashcardEmptyState());
    } else {
      emit(FlashcardCardsLoadedState());
    }
  }

  // الحصول على السؤال الحالي
  String get currentQuestion {
    if (cards.isEmpty || currentIndex >= cards.length) return '';
    return cards[currentIndex]['question'] ?? '';
  }

  // الحصول على الإجابة الحالية
  String get currentAnswer {
    if (cards.isEmpty || currentIndex >= cards.length) return '';
    return cards[currentIndex]['answer'] ?? '';
  }

  // عدد البطاقات الكلي
  int get totalCards => cards.length;

  // هل يمكن الانتقال للبطاقة التالية
  bool get canGoNext => currentIndex < cards.length - 1;

  // هل يمكن الانتقال للبطاقة السابقة
  bool get canGoPrevious => currentIndex > 0;

  // الانتقال للبطاقة التالية
  void nextCard() {
    if (canGoNext) {
      currentIndex++;
      emit(FlashcardNavigationState());
    }
  }

  // الانتقال للبطاقة السابقة
  void previousCard() {
    if (canGoPrevious) {
      currentIndex--;
      emit(FlashcardNavigationState());
    }
  }

  // إعادة تعيين الحالة
  void reset() {
    currentIndex = 0;
    cards = [];
    emit(FlashcardInitial());
  }
}