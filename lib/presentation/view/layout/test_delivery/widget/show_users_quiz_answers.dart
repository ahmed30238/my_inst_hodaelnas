import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/legend_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/quiz_shimmer.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_answers_quiz_question_list.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_data_in_quiz_answer_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShowUsersQuizAnswers extends StatefulWidget {
  final int quizId;
  final String quizTitle;
  const ShowUsersQuizAnswers({
    super.key,
    required this.quizId,
    required this.quizTitle,
  });

  @override
  State<ShowUsersQuizAnswers> createState() => _ShowUsersQuizAnswersState();
}

class _ShowUsersQuizAnswersState extends State<ShowUsersQuizAnswers> {
  late TestsAndDeliveryCubit cubit;
  PageController pageController = PageController();
  int currentStudentIndex = 0;

  @override
  void initState() {
    cubit = context.read<TestsAndDeliveryCubit>();
    super.initState();
    cubit.getQuizUsersAnswer(quizId: widget.quizId);
    cubit.getQuiz(quizId: widget.quizId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: widget.quizTitle,
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var data = cubit.quizUsersAnswerEntity?.data;
              if (data == null || data.isEmpty) {
                return const Expanded(
                  child: Center(
                    child: Text('لا توجد إجابات متاحة'),
                  ),
                );
              }

              return Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: data.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentStudentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    var datum = data[index];
                    return Column(
                      children: [
                        24.ph,
                        StudentDataInQuizAnswerWidget(
                          stdName: datum.user?.name ?? "",
                          quizTitle: widget.quizTitle,
                          stdImage: datum.user?.image ?? "",
                        ),
                        32.ph,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "الأسئلة والإجابات",
                              style: MainTextStyle.boldTextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                        8.ph,
                        const LegendWidget(),
                        8.ph,
                        BlocBuilder(
                          bloc: cubit,
                          builder: (context, state) {
                            if (cubit.quizLoader) {
                              return const QuizListShimmer();
                            }

                            final questions = cubit.getQuizEntities?.data?.questions;
                            final studentAnswers = datum.answers;

                            if (questions == null || questions.isEmpty) {
                              return const Center(
                                child: Text('لا توجد أسئلة متاحة'),
                              );
                            }

                            return Expanded(
                              child: QuizQuestionsList(
                                questions: questions,
                                studentAnswers: studentAnswers,
                              ),
                            );
                          },
                        ),
                        8.ph,
                      ],
                    );
                  },
                ),
              );
            },
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var data = cubit.quizUsersAnswerEntity?.data;
              return StudentsChangeItem(
                onNextTap: () {
                  if (data != null && currentStudentIndex < data.length - 1) {
                    pageController.animateToPage(
                      currentStudentIndex + 1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                onPreviousTap: () {
                  if (currentStudentIndex > 0) {
                    pageController.animateToPage(
                      currentStudentIndex - 1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                height: 75.h,
                allStudentLength: data?.length ?? 0,
                currentStudent: currentStudentIndex + 1,
                studentName: data?[currentStudentIndex].user?.name ?? "",
                containerColor: MainColors.formFieldgrayfillColor,
              );
            },
          ),
        ],
      ),
    );
  }
}