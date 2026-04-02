import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/show_report_questions_model.dart';
import 'inter_face.dart';

class LectureReportDetailsView extends StatefulWidget {
  final ReportQuestionsProvider cubit;
  final int meetingSessionId;
  final int reportForId;
  final String reportForType;
  final int reportMakerId;
  final String reportMakerType;

  const LectureReportDetailsView({
    super.key,
    required this.cubit,
    required this.meetingSessionId,
    required this.reportForId,
    required this.reportForType,
    required this.reportMakerId,
    required this.reportMakerType,
  });

  @override
  State<LectureReportDetailsView> createState() =>
      _LectureReportDetailsViewState();
}

class _LectureReportDetailsViewState extends State<LectureReportDetailsView> {
  @override
  void initState() {
    super.initState();
    widget.cubit.getReportQuestions(
      meetingSessionId: widget.meetingSessionId,
      reportForId: widget.reportForId,
      reportForType: widget.reportForType,
      reportMakerId: widget.reportMakerId,
      reportMakerType: widget.reportMakerType,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = widget.cubit;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: cubit.reportQuestionsEntity?.data?.first.program ?? "",
        leadingText: "بيانات الطالب",
        leadingCustomWidth: 120.w,
        isCenterTitle: true,
        onLeadinTap: () => back(context),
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
            // لو الـ cubit هو Cubit نقدر نستخدم BlocBuilder
            // لو لأ نستخدم StatefulWidget مع setState أو StreamBuilder
            _buildContent(cubit),
            24.ph,
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ReportQuestionsProvider cubit) {
    // لو الـ cubit هو Bloc نستخدم BlocBuilder
    if (cubit is Cubit) {
      return BlocBuilder(
        bloc: cubit as Cubit,
        builder: (context, state) => _buildBody(cubit),
      );
    }
    // fallback
    return _buildBody(cubit);
  }

  Widget _buildBody(ReportQuestionsProvider cubit) {
    if (cubit.getReportQuestionsLoader) {
      return Expanded(
        child: Center(
          child: CircularProgressIndicator(color: MainColors.primary),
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
          return EssayReportQuestion(question: question);
        },
        separatorBuilder: (context, index) => 10.ph,
        itemCount: questions.length,
      ),
    );
  }
}

class EssayReportQuestion extends StatelessWidget {
  const EssayReportQuestion({super.key, required this.question});

  final ShowReportQuestionsDatumModel? question;

  @override
  Widget build(BuildContext context) {
    String? answer = question?.answer;
    var rightMultiSelectTitle = question?.reportQuestion?.options
        ?.firstWhere(
          (element) =>
              element.id! ==
              int.tryParse(question?.reportQuestionAnswerId ?? ""),
          orElse: () => ShowReportQuestionsOptionModel(),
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
            ).copyWith(height: 1.5),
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
