import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/question_an_sol_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_state.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWorkEvaluationView extends StatefulWidget {
  final int assignmentId;

  const HomeWorkEvaluationView({
    super.key,
    required this.assignmentId,
  });

  @override
  State<HomeWorkEvaluationView> createState() => _HomeWorkEvaluationViewState();
}

class _HomeWorkEvaluationViewState extends State<HomeWorkEvaluationView> {
  late TestsAndDeliveryCubit cubit;

  @override
  void initState() {
    cubit = context.read<TestsAndDeliveryCubit>();
    cubit.getAssignemtDetails(assignmentId: widget.assignmentId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                    leadingText: "الإختبارات",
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
                "لم يقم احد من الطلاب بالتسليم بعد",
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
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 80.w,
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 12.w),
                                    child: Text(
                                      "بيانات الطالب",
                                      style: MainTextStyle.mediumTextStyle(
                                        fontSize: 12,
                                        color: MainColors.grayTextColors,
                                      ),
                                    ),
                                  ),
                                  8.ph,
                                  SizedBox(
                                    width: 108.57.w,
                                    child: Row(
                                      children: [
                                        AvatarImage(
                                          shape: BoxShape.circle,
                                          imageUrl: model[index].userImage,
                                          height: 24.h,
                                          width: 24.w,
                                        ),
                                        8.pw,
                                        Expanded(
                                          child: Text(
                                            model[index].user ?? "",
                                            style: MainTextStyle.boldTextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              16.pw,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 80.w,
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 12.w),
                                    child: Text(
                                      "إسم الإختبار",
                                      style: MainTextStyle.mediumTextStyle(
                                        fontSize: 12,
                                        color: MainColors.grayTextColors,
                                      ),
                                    ),
                                  ),
                                  8.ph,
                                  SizedBox(
                                    child: Text(
                                      model[index].title ?? "",
                                      style: MainTextStyle.boldTextStyle(
                                          fontSize: 12),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ).center(),
                        ),
                        44.ph,
                        Text(
                          "الأسئلة و الإجابات",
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
                          curve: Curves.bounceIn);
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
                    containerColor: MainColors.formFieldgrayfillColor,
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
