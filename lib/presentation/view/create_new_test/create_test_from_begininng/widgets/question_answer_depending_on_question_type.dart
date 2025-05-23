import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:flutter/material.dart';

class QuestionAnswerDependingOnQuestionType extends StatelessWidget {
  final int questionIndex;
  final String qtype;
  final TextEditingController essayQuestionAnswerConrtoller;
  // final TextEditingController multipleChoicesControllers;
  final VoidCallback onMultipleChoiceTap;

  const QuestionAnswerDependingOnQuestionType({
    super.key,
    required this.qtype,
    required this.questionIndex,
    required this.essayQuestionAnswerConrtoller,
    // required this.multipleChoicesControllers,
    required this.onMultipleChoiceTap,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = CreateTestFromBeginningCubit.get(context);

    // استبدل القائمة الثابتة بقائمة قابلة للتعديل
    _initializeOptionsIndex(cubit, questionIndex);

    switch (qtype) {
      case "سؤال مقالي":
        return QuestionAreaItem(
          qText: "الاجابة",
          validator: customValidation,
          enabled: true,
          controller: essayQuestionAnswerConrtoller,
        );

      case "صح و خطأ":
        _ensureTrueFalseControllers(cubit, questionIndex);
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) {
            final isSelected = index == cubit.optionsIndex[questionIndex];
            return InkWell(
              onTap: () =>
                  cubit.changeTrueFalseQuestionIndex(index, questionIndex),
              child: MultipleChoiceWidget(
                
                validator: (v) => v?.isEmpty ?? true ? "مطلوب" : null,
                controller: cubit.trueFalseOptionsControllers[questionIndex]
                    [index],
                symbol: answersSymbols[index],
                isSelected: isSelected,
              ),
            );
          },
          itemCount: 2,
        );

      case "إختيار من متعدد":
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) {
           bool isSelcted = index == cubit.multiOptionsIndex[questionIndex];
            return GestureDetector(
              onTap: () => cubit.changeMultiOptionIndex(index,qIndex: questionIndex),
              child: MultipleChoiceWidget(
                enabled: true,
                validator: customValidation,
                controller: cubit.multipleChoicesControllers[questionIndex][index],
                symbol: answersSymbols[index],
                isSelected: isSelcted,
              ),
            );
          },
          itemCount: 4,
        );

      default:
        return const Text("نوع السؤال غير معروف");
    }
  }

  // دالة لتهيئة optionsIndex بطريقة آمنة
  void _initializeOptionsIndex(
      CreateTestFromBeginningCubit cubit, int questionIndex) {
    if (cubit.optionsIndex.isEmpty) {
      cubit.optionsIndex = List.filled(questionIndex + 1, 0);
    } else if (cubit.optionsIndex.length <= questionIndex) {
      cubit.optionsIndex = List.from(cubit.optionsIndex)
        ..addAll(List.filled(questionIndex - cubit.optionsIndex.length + 1, 0));
    }
  }

  // دالة للتأكد من وجود وحدات تحكم كافية
  void _ensureTrueFalseControllers(
      CreateTestFromBeginningCubit cubit, int questionIndex) {
    if (cubit.trueFalseOptionsControllers.length <= questionIndex) {
      cubit.trueFalseOptionsControllers =
          List.from(cubit.trueFalseOptionsControllers)
            ..add(
              List.generate(
                2,
                (index) =>
                    TextEditingController(text: index == 0 ? "صح" : "خطأ"),
              ),
            );
    }
  }
}
