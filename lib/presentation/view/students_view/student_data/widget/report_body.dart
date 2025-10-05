import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/component/custom_animation.dart';
import '../../../../../core/theme/colors/main_colors.dart';
import '../../../../../core/theme/text_styles.dart/styles.dart';

class ReportBody extends StatelessWidget {
  final List<String> date;
  final List<String> title;
  final List<String> description;
  final int length;
  final StudentsCubit cubit;

  const ReportBody({
    super.key,
    required this.date,
    required this.title,
    required this.description,
    required this.length,
    required this.cubit,
    // required this.note,
  });

  @override
  Widget build(BuildContext context) {
    if (length == 0) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              "لا تقارير",
              style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                color: MainColors.onPrimary,
              ),
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => ReportItem(
        description: description[index],
        title: title[index],
        onTap: () => Navigator.pushNamed(
          context,
          RoutePaths.lectureReportDetailsView,
          arguments: {"index": index, "cubit": cubit},
        ),
      ),
      separatorBuilder: (context, index) => const SeparatedWidget(),
      itemCount: length,
    );
  }
}
