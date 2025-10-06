import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/controller/students/students_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/show_report_questions_model.dart';

class LectureReportDetailsView extends StatefulWidget {
  final int index;

  const LectureReportDetailsView({super.key, required this.index});

  @override
  State<LectureReportDetailsView> createState() => _LectureReportDetailsViewState();
}

class _LectureReportDetailsViewState extends State<LectureReportDetailsView> {
  late StudentsCubit cubit;

  @override
  void initState() {
    cubit = context.read<StudentsCubit>();
    super.initState();
    cubit.getReportQuestions(index: widget.index);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle:
        cubit.reportQuestionsEntity?.data?[widget.index].program ?? "",
        leadingText: "بيانات الطالب",
        leadingCustomWidth: 120.w,
        isCenterTitle: true,
        onLeadinTap: ()=> back(context),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            24.ph,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                "إسم البرنامج",
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
            ),
            14.ph,
            BlocBuilder<StudentsCubit, StudentsState>(
              builder: (context, state) {
                if (cubit.getReportQuestionsLoader) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: MainColors.primary,
                    ),
                  );
                }
                return Text(
                  cubit.reportQuestionsEntity?.data?.first.program ?? "",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                  ),
                );
              },
            ),
            40.ph,
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                if (cubit.getReportQuestionsLoader) {
                  return Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: MainColors.primary,
                      ),
                    ),
                  );
                }

                if (state is GetReportQuestionsErrorState) {
                  return Expanded(
                    child: Center(
                      child: Text(
                        "حدث خطأ في تحميل البيانات",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 14,
                          color: MainColors.onError,
                        ),
                      ),
                    ),
                  );
                }

                var questions = cubit.reportQuestionsEntity?.data;
                if (questions == null || questions.isEmpty) {
                  return Expanded(
                    child: Center(
                      child: Text(
                        "لا توجد أسئلة متاحة",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 14,
                          color: MainColors.onSurfaceSecondary,
                        ),
                      ),
                    ),
                  );
                }

                return Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      var question = questions[index];
                      return EssayReportQuestion(
                        question: question,
                      );
                    },
                    separatorBuilder: (context, index) => 10.ph,
                    itemCount: questions.length,
                  ),
                );
              },
            ),
            24.ph,
          ],
        ),
      ),
    );
  }
}

class EssayReportQuestion extends StatelessWidget {
  const EssayReportQuestion({
    super.key,
    required this.question,
  });

  final ShowReportQuestionsDatumModel? question;

  @override
  Widget build(BuildContext context) {
    String? answer = question?.answer;
    var rightMultiSelectTitle = question?.reportQuestion?.options
        ?.firstWhere(
          (element) =>
      element.id! ==
          int.tryParse(
            question?.reportQuestionAnswerId ?? "",
          ),
      orElse: () =>
          ShowReportQuestionsOptionModel(),
    )
        .title;
    return Container(
      padding: EdgeInsets.all(16.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: MainColors.inputFill,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            question?.reportQuestion?.title ?? "",
            style: MainTextStyle.boldTextStyle(
              fontSize: 15,
              color: MainColors.primary,
            ),
          ),
          8.ph,
          Text(
            answer ?? rightMultiSelectTitle ?? "لا توجد إجابة",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.onSurfaceSecondary,
            ).copyWith(
              height: 1.5,
            ),
          ),
          if (question?.note?.isNotEmpty ?? false) ...[
            8.ph,
            Text(
              "ملحوظة: ${question?.note}",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}