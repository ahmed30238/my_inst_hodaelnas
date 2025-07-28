import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/quiz_shimmer.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_data_in_quiz_answer_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowUsersQuizAnswers extends StatefulWidget {
  const ShowUsersQuizAnswers({super.key});

  @override
  State<ShowUsersQuizAnswers> createState() => _ShowUsersQuizAnswersState();
}

class _ShowUsersQuizAnswersState extends State<ShowUsersQuizAnswers> {
  late TestsAndDeliveryCubit cubit;
  @override
  void initState() {
    cubit = context.read<TestsAndDeliveryCubit>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "اسم الاختبار",
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: 2,
              controller: PageController(),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    24.ph,
                    const StudentDataInQuizAnswerWidget(
                      stdName: "stdName",
                      quizTitle: "quizTitle",
                      stdImage: "stdImage",
                    ),
                    32.ph,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "الاسالة والاجابات",
                          style: MainTextStyle.boldTextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    8.ph,
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) {
                        if (cubit.quizLoader) {
                          return const QuizListShimmer();
                        }

                        final questions =
                            cubit.getQuizEntities?.data?.questions;

                        if (questions == null || questions.isEmpty) {
                          return const Center(
                            child: Text('لا توجد أسئلة متاحة'),
                          );
                        }

                        return Expanded(
                          child: ListView.builder(
                            itemCount: questions.length,
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            itemBuilder: (context, index) {
                              final quizItem = questions[index];
                              return _buildQuestionWidget(quizItem, index);
                            },
                          ),
                        );
                      },
                    ),
                    8.ph,
                  ],
                );
              },
            ),
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              // var assignments = cubit.assignmentList;
              return StudentsChangeItem(
                onNextTap: () {
                  // cubit.pageViewController.animateToPage(cubit.pageIndex + 1,
                  //     duration: const Duration(milliseconds: 300),
                  //     curve: Curves.bounceIn);
                },
                onPreviousTap: () {
                  // cubit.pageViewController.animateToPage(
                  //   2,
                  //   duration: const Duration(milliseconds: 300),
                  //   curve: Curves.bounceIn,
                  // );
                },
                height: 75.h,
                allStudentLength: 3, //assignments.length,
                currentStudent: 3,
                studentName: "", //assignments[cubit.pageIndex].user ?? "",
                containerColor: MainColors.formFieldgrayfillColor,
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _buildQuestionWidget(GetQuizQuestionModel? quizItem, int index) {
  if (quizItem == null) {
    return const SizedBox.shrink();
  }

  final questionNumber = index + 1;
  final questionType = quizItem.type ?? "";
  final questionLevel = quizItem.level ?? "";
  final questionTitle = quizItem.title ?? "";

  switch (questionType) {
    case "text":
      return _buildEssayQuestion(
        level: questionLevel,
        questionNumber: questionNumber,
        type: questionType,
        title: questionTitle,
      );

    case "multiple_choice":
      return _buildMultipleChoiceQuestion(
        questionNumber: questionNumber,
        type: questionType,
        level: questionLevel,
        title: questionTitle,
        options: quizItem.options ?? [],
      );

    default: // true/false questions
      return _buildTrueFalseQuestion(
        index: index,
        level: questionLevel,
        type: questionType,
        title: questionTitle,
        options: quizItem.options ?? [],
      );
  }
}

Widget _buildEssayQuestion({
  required String level,
  required int questionNumber,
  required String type,
  required String title,
}) {
  return EssayQuestionWidget(
    level: level,
    questionNumber: questionNumber,
    type: type,
    controller: TextEditingController(text: title),
  );
}

// دالة بناء الأسئلة متعددة الخيارات
Widget _buildMultipleChoiceQuestion({
  required int questionNumber,
  required String type,
  required String level,
  required String title,
  required List<GetQuizOptionModel> options,
}) {
  return MultipleChoiseAreaWidget(
    isEditable: false,
    questionNumber: questionNumber,
    enabled: false,
    type: type,
    level: level,
    controller: TextEditingController(text: title),
    choices: _buildChoiceWidgets(options),
  );
}

// دالة بناء أسئلة صح/خطأ
Widget _buildTrueFalseQuestion({
  required int index,
  required String level,
  required String type,
  required String title,
  required List<GetQuizOptionModel> options,
}) {
  // التأكد من وجود خيارين فقط للأسئلة الصحيحة/الخاطئة
  final trueFalseOptions = options.take(2).toList();

  return TrueFalseQuestionAreaWidget(
    isEditable: false,
    index: index,
    level: level,
    type: type,
    controller: TextEditingController(text: title),
    choices: _buildChoiceWidgets(trueFalseOptions, isTrueFalse: true),
  );
}

// دالة بناء عناصر الخيارات
List<Widget> _buildChoiceWidgets(
  List<GetQuizOptionModel> options, {
  bool isTrueFalse = false,
}) {
  return List.generate(
    options.length,
    (index) {
      final option = options[index];
      final isSelected = option.optionStatus == "correct";
      final symbol = answersSymbols[index];

      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: isTrueFalse ? 4.w : 6.h,
        ),
        child: MultipleChoiceWidget(
          enabled: false,
          isSelected: isSelected,
          controller: TextEditingController(text: option.title ?? ""),
          symbol: symbol,
        ),
      );
    },
  );
}
