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
import 'package:eazifly/core/extensions/context.dart';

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

  @override
  void initState() {
    cubit = context.read<TestsAndDeliveryCubit>();
    cubit.changeCurrentStudentIndex(0);
    super.initState();
    cubit.getQuizUsersAnswer(quizId: widget.quizId);
    cubit.getQuiz(quizId: widget.quizId,context: context);
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: widget.quizTitle,
        leadingText: lang.back,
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
                return Expanded(
                  child: Center(
                    child: Text(
                      lang.noStudentsAvailable,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.primary,
                      ),
                    ),
                  ),
                );
              }

              return Expanded(
                child: PageView.builder(
                  controller: cubit.pageController,
                  itemCount: data.length,
                  onPageChanged: cubit.changeCurrentStudentIndex,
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
                              lang.questionsAndAnswers,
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

                            final questions =
                                cubit.getQuizEntities?.data?.questions;
                            final studentAnswers = datum.answers;

                            if (studentAnswers == null ||
                                studentAnswers.isEmpty) {
                              return Expanded(
                                child: Center(
                                  child: Text(
                                    lang.studentDidNotTakeExam,
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 14,
                                      color: MainColors.primary,
                                    ),
                                  ),
                                ),
                              );
                            }

                            return Expanded(
                              child: QuizQuestionsList(
                                questions: questions ?? [],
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
              if (data == null || data.isEmpty) {
                return const SizedBox.shrink();
              }
              return StudentsChangeItem(
                onNextTap: () {
                  if (cubit.currentStudentIndex < data.length - 1) {
                    cubit.pageController.animateToPage(
                      cubit.currentStudentIndex + 1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                onPreviousTap: () {
                  if (cubit.currentStudentIndex > 0) {
                    cubit.pageController.animateToPage(
                      cubit.currentStudentIndex - 1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                height: 75.h,
                allStudentLength: data.length,
                currentStudent: cubit.currentStudentIndex + 1,
                studentName: data[cubit.currentStudentIndex].user?.name ?? "",
                containerColor: MainColors.surfaceContainerHighest,
              );
            },
          ),
        ],
      ),
    );
  }
}
