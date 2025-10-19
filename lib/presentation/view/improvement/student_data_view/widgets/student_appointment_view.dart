import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/routes/paths.dart';
import '../../../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';

class TimeTable extends StatelessWidget {
  final GeneralSessionsListEntity? model;
  final ScrollController scrollController;
  final double? separatorPadding;
  final bool isLoadingMore;

  const TimeTable({
    super.key,
    this.separatorPadding,
    required this.model,
    required this.scrollController,
    this.isLoadingMore = false,
  });

  @override
  Widget build(BuildContext context) {
    final sessions = model?.data ?? [];

    if (sessions.isEmpty && !isLoadingMore) {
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
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        if (index == sessions.length) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const LectureTimeTableLoaderContainer(),
          );
        }

        return LectureTimeTableContainer(
          model: model?.data?[index],
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutePaths.lectureView,
              arguments: model?.data?[index].id,
            );
          },
        );
      },
      itemCount: sessions.length + (isLoadingMore ? 1 : 0),
      separatorBuilder: (context, index) {
        if (index == sessions.length - 1 && isLoadingMore) {
          return SizedBox(height: separatorPadding ?? 16.h);
        }
        return SizedBox(height: separatorPadding ?? 16.h);
      },
    );
  }
}
