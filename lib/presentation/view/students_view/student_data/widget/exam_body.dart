import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_training.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/routes/paths.dart';
import '../../../../../domain/entities/general_entities/taps_entities/quiz_entities.dart';

class ExamBodyWidget extends StatelessWidget {
  final GeneralQuizzesListEntity? data;
  final double? separatorPadding;
  final ScrollController scrollController;

  const ExamBodyWidget({
    super.key,
    this.separatorPadding,
    required this.data,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    if (data?.data?.isEmpty == true) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              lang.noExams,
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ).copyWith(color: MainColors.onPrimary),
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: data?.data?.length ?? 0,
      itemBuilder: (context, index) {
        final quizItem = data?.data?[index];
        final int fullMark =
            quizItem?.questions?.fold<int>(
              0,
              (sum, element) => sum + int.parse(element.mark ?? ""),
            ) ??
            0;
        final int studentMark =
            int.tryParse(quizItem?.userAnswer?.totalMark ?? "") ?? 0;
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutePaths.examViewPath,
              arguments: {"quizId": quizItem?.id},
            );
          },
          child: Column(
            children: [
              CustomListTile(
                iconContainerColor: MainColors.background,
                title: quizItem?.title,
                subTitle: quizItem?.level,
                trailing: ExamBodyCustomTrailing(
                  statusString: quizItem?.level ?? "",
                  isNewQuiz: quizItem?.userAnswer != null,
                  fullMark: fullMark.toString(),
                  studentMark: studentMark.toString(),
                ),
                icon: MyImages.drawerSett,
              ),
              if (index == (data?.data?.length ?? 0) - 1)
                SizedBox(height: 16.h),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) =>
          SizedBox(height: separatorPadding ?? 16.h),
    );
  }
}
