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

class ExamBodyWidget extends StatelessWidget {
  final int listLength;
  final List<String> title;
  final List<String> subTitle;
  final List<String> state;
  final double? separatorPadding;
  final void Function (int index) onTap;

  const ExamBodyWidget({
    super.key,
    required this.listLength,
    required this.title,
    required this.subTitle,
    required this.state,
    this.separatorPadding, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    if (listLength == 0) {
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
              style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                color: MainColors.onPrimary,
              ),
            ),
          ),
        ],
      );
    }
    final safeLength = [
      listLength,
      title.length,
      subTitle.length,
    ].reduce((a, b) => a < b ? a : b);
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: safeLength,
      itemBuilder: (context, index) {
        // final quiz = quizzes[index];
        return Column(
          children: [
            CustomListTile(
              onTap: () {
                onTap.call(index);
              },
              iconContainerColor: MainColors.background,
              title: title[index],
              subTitle: subTitle[index],
              trailing: ExamBodyCustomTrailing(
                statusString: state[index],
                isNewStudent: index == 0,
              ),
              icon: MyImages.drawerSett,
            ),
            if (index == safeLength - 1) SizedBox(height: 16.h),
          ],
        );
      },
      separatorBuilder: (context, index) => SizedBox(
        height: separatorPadding ?? 16.h,
      ),
    );
  }
}