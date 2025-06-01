import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/exam_body_training.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';


class ExamBodyWidget extends StatelessWidget {
  final GetUserQuizzesEntities model;
  final double? separatorPadding;

  const ExamBodyWidget({
    super.key,
    required this.model,
    this.separatorPadding,
  });

  @override
  Widget build(BuildContext context) {
    final quizzes = model.data ?? [];

    if (quizzes.isEmpty) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              "لا يوجد امتحانات",
              style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                color: MainColors.black,
              ),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        final quiz = quizzes[index];
        return Column(
          children: [
            CustomListTile(
              onTap: () {},
              iconContainerColor: MainColors.white,
              title: quiz.level,
              subTitle: quiz.numberOfQuestions ?? "",
              trailing: ExamBodyCustomTrailing(
                status: StudentStatus.acceptable,
                isNewStudent: index == 0,
              ),
              icon: MyImages.drawerSett,
            ),
            if (index == quizzes.length - 1) SizedBox(height: 16.h),
          ],
        );
      },
      separatorBuilder: (context, index) => SizedBox(
        height: separatorPadding ?? 16.h,
      ),
    );
  }
}
