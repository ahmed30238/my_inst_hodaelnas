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
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            var model = cubit.getAssignmentDetailsEntities?.data?.first;
            return CustomAppBar(
              mainTitleFontSize: 15,
              mainTitle: model?.title ?? "Loading...",
              leadingText: "الإختبارات",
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

          var model = cubit.getAssignmentDetailsEntities?.data;

          if (model?.isEmpty == true) {
            return const Center(child: Text("No data available"));
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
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
                                margin: EdgeInsets.symmetric(horizontal: 12.w),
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
                                      imageUrl:
                                          "https://hossam.mallahsoft.com/storage/client/instructor/1742280038.png",
                                      height: 24.h,
                                      width: 24.w,
                                    ),
                                    8.pw,
                                    Expanded(
                                      child: Text(
                                        model?.first.user ?? "",
                                        style: MainTextStyle.boldTextStyle(
                                            fontSize: 12),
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
                                margin: EdgeInsets.symmetric(horizontal: 12.w),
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
                                  "title", //  model.title ?? "",
                                  style:
                                      MainTextStyle.boldTextStyle(fontSize: 12),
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
                      mark: "10", // model.mark ?? "",
                      question: "", //model.text ?? "",
                    ),
                  ],
                ),
              ),
              8.ph,
              StudentsChangeItem(
                height: 75.h,
                allStudentLength: 4,
                currentStudent: 5,
                studentName: "محمود",
                containerColor: MainColors.formFieldgrayfillColor,
              ),
            ],
          );
        },
      ),
    );
  }
}
