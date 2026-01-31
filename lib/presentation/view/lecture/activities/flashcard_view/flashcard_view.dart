import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly/presentation/view/lecture/activities/flashcard_view/widget/flip_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/extensions/context.dart';
import '../../../../controller/lecture/flash_card_cubit/flash_card_cubit.dart';
import '../../../../controller/lecture/lecture_state.dart';

class FlashcardView extends StatefulWidget {
  final int flashCardId;

  const FlashcardView({super.key, required this.flashCardId});

  @override
  State<FlashcardView> createState() => _FlashcardViewState();
}

class _FlashcardViewState extends State<FlashcardView> {
  late final LectureCubit lectureCubit;
  late final FlashcardCubit flashcardCubit;

  @override
  void initState() {
    super.initState();
    lectureCubit = LectureCubit.get(context);
    flashcardCubit = FlashcardCubit.get(context);

    lectureCubit.getFlashCardById(
      flashCardId: widget.flashCardId,
      context: context,
    );
  }

  List<Map<String, String>> _getCardsFromEntity() {
    final questions = lectureCubit.getFlashCardByIdEntity?.data?.questions;

    if (questions == null || questions.isEmpty) {
      return [];
    }

    return questions.map((question) {
      return {
        'question': question.question ?? 'لا يوجد سؤال',
        'answer': question.answer ?? 'لا توجد إجابة',
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    return Scaffold(
      appBar: CustomAppBar(
        mainTitle:
            lectureCubit.getFlashCardByIdEntity?.data?.title ?? "Flashcard",
        leadingText: lang.back,
        isCenterTitle: true,
        onLeadinTap: () {
          // إعادة تعيين حالة البطاقات عند الخروج
          flashcardCubit.reset();
          back(context);
        },
      ),
      body: BlocConsumer<LectureCubit, LectureState>(
        listener: (context, state) {
          // عند نجاح تحميل البيانات، نهيئ البطاقات في FlashcardCubit
          if (state is GetFlashCardByIdSuccessState) {
            final cards = _getCardsFromEntity();
            flashcardCubit.initializeCards(cards);
          }
        },
        builder: (context, state) {
          // في حالة التحميل
          if (lectureCubit.getFlashCardByIdLoader) {
            return const Center(child: CircularProgressIndicator());
          }

          // في حالة الخطأ
          if (state is GetFlashCardByIdErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.error,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      lectureCubit.getFlashCardById(
                        flashCardId: widget.flashCardId,
                        context: context,
                      );
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          // عرض البطاقات
          return const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Expanded(child: FlipCardWidget())],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    // تنظيف الحالة عند إغلاق الصفحة
    flashcardCubit.reset();
    super.dispose();
  }
}
