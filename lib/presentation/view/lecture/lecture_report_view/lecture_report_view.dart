import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/assignment_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/report_form_body.dart';
import 'package:eazifly/presentation/view/lecture/lecture_report_view/widgets/student_evaluation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureReportView extends StatefulWidget {
  final int programId;
  final List<int> userId;
  final int sessionId;

  const LectureReportView({
    super.key,
    required this.programId,
    required this.userId,
    required this.sessionId,
  });

  @override
  State<LectureReportView> createState() => _LectureReportViewState();
}

class _LectureReportViewState extends State<LectureReportView> {
  @override
  Widget build(BuildContext context) {
    var cubit = LectureReportCubit.get(context);
    var appBarTitles = [
      "تقرير المعلم عن المحاضرة",
      "انشاء تسليم",
      "تقييم الطالب",
    ];
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            isCenterTitle: true,
            mainTitle: appBarTitles[cubit.stepperIndex],
            leadingText: "عودة",
            onLeadinTap: () => cubit.decrementStepperIndex(context),
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          8.ph,
          BlocConsumer<LectureReportCubit, LecturereportState>(
            listener: (context, state) {},
            builder: (context, state) {
              return CustomStepper(
                stepperIndex: cubit.stepperIndex,
                stepperBars: 3,
                centerItemPadding: 8.w,
                rowAlignment: MainAxisAlignment.center,
              );
            },
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => SizedBox(
              height: 700.h,
              child: switch (cubit.stepperIndex) {
                0 => ReportFormBody(
                  programId: widget.programId,
                  sessionId: widget.sessionId,
                  userId: widget.userId,
                ),
                1 => LectureAssignment(sessionId: widget.sessionId),
                2 => StudentEvaluation(
                  sessionId: widget.sessionId,
                  userId: widget.userId,
                  programId: widget.programId,
                ),
                _ => const SizedBox.shrink(),
              },
              //  cubit.bodiesList[cubit.stepperIndex],
            ),
          ),
        ],
      ),
    );
  }
}
