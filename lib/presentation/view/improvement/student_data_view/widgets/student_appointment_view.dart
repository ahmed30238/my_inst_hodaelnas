import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/routes/paths.dart';

class TimeTable extends StatelessWidget {
  final GetMySessionsEntity? model;
  final ScrollController scrollController;

  final double? separatorPadding;

  const TimeTable({super.key, this.separatorPadding, required this.model,required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final sessions = model?.data ?? [];

    if (sessions.isEmpty) {
      return Column(
        children: [
          LottieBuilder.asset(
            CustomAnimation.noData,
            height: 300.h,
            width: 300.w,
          ),
          Center(
            child: Text(
              "لا يوجد مواعيد",
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ).copyWith(color: MainColors.onPrimary),
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      controller: scrollController,
      // physics: const NeverScrollableScrollPhysics(),
      // shrinkWrap: true,
      itemBuilder: (context, index) => LectureTimeTableContainer(
        model: model?.data?[index],
        onTap: () {
          Navigator.pushNamed(
            context,
            RoutePaths.lectureView,
            arguments: model?.data?[index].id,
          );
        },
      ),
      itemCount: sessions.length,
      separatorBuilder: (context, index) =>
          SizedBox(height: separatorPadding ?? 16.h),
    );
  }
}
