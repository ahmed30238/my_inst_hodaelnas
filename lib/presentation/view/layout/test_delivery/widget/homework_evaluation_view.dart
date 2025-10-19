import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/question_an_sol_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/student_data_in_quiz_answer_widget.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWorkEvaluationView extends StatefulWidget {
  final int assignmentId;

  const HomeWorkEvaluationView({super.key, required this.assignmentId});

  @override
  State<HomeWorkEvaluationView> createState() => _HomeWorkEvaluationViewState();
}

class _HomeWorkEvaluationViewState extends State<HomeWorkEvaluationView> {
  late TestsAndDeliveryCubit cubit;

  @override
  void initState() {
    cubit = context.read<TestsAndDeliveryCubit>();
    cubit.fillPageIndex(0);
    cubit.getAssignemtDetails(assignmentId: widget.assignmentId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight.h),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            // var model = assignmentList.first;
            var model = cubit.assignmentList;
            return model.isNotEmpty
                ? CustomAppBar(
                    mainTitleFontSize: 15,
                    mainTitle: model.first.title ?? "Loading...",
                    leadingText: lang.exams,
                    isCenterTitle: true,
                    onLeadinTap: () => back(context),
                  )
                : CustomAppBar(
                    mainTitle: "",
                    leadingText: "",
                    isCenterTitle: true,
                    onLeadinTap: () => back(context),
                  );
          },
        ),
      ),
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) {
          if (cubit.getAssignmentsDetailsLoader) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GetUserAssignmentErrorState) {
            return Center(child: Text("Error: ${state.errorMessage}"));
          }

          var model = cubit.assignmentList;

          if (model.isEmpty == true) {
            return Center(
              child: Text(
                lang.noStudentSubmissions,
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: PageView.builder(
                  itemCount: model.length,
                  physics: const BouncingScrollPhysics(),
                  controller: cubit.pageViewController,
                  onPageChanged: (value) {
                    cubit.fillPageIndex(value);
                  },
                  itemBuilder: (context, index) {
                    var model2 = model[index];
                    return Column(
                      children: [
                        24.ph,
                        StudentDataInQuizAnswerWidget(
                          quizTitle: model2.title ?? "",
                          stdImage: model2.userImage ?? "",
                          stdName: model2.user ?? "",
                        ),
                        44.ph,
                        Text(
                          lang.questionsAndAnswers,
                          style: MainTextStyle.boldTextStyle(fontSize: 14),
                        ).symPadding(horizontal: 16.w),
                        12.ph,
                        QuestionAndSolutionContainer(
                          studentVoiceNote: model2.voiceNote,
                          instructorNote: model2.instructorNote,
                          instructorVoiceNote: model2.instructorVoiceNote,
                          attachements: [model2.file ?? ""],
                          cubit: cubit,
                          answer: model2.answer ?? "",
                          mark: model2.mark ?? "",
                          question: model2.text ?? "",
                        ),
                      ],
                    );
                  },
                ),
              ),
              8.ph,
              BlocBuilder(
                bloc: cubit,
                builder: (context, state) {
                  var assignments = cubit.assignmentList;
                  return StudentsChangeItem(
                    onNextTap: () {
                      cubit.pageViewController.animateToPage(
                        cubit.pageIndex + 1,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.bounceIn,
                      );
                    },
                    onPreviousTap: () {
                      cubit.pageViewController.animateToPage(
                        cubit.pageIndex - 1,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.bounceIn,
                      );
                    },
                    height: 75.h,
                    allStudentLength: assignments.length,
                    currentStudent: cubit.pageIndex + 1,
                    studentName: assignments[cubit.pageIndex].user ?? "",
                    containerColor: MainColors.surfaceContainerHighest,
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
