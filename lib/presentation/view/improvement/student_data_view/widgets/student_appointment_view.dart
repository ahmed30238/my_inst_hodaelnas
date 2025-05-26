import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_cubit.dart';
import 'package:eazifly/presentation/controller/home_page/home_page_state.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_time_table_container.dart';
import 'package:eazifly/presentation/view/main_page/widgets/lecture_timetable_loader_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class TimeTable extends StatelessWidget {
  final GetMySessionsEntities model;
  final double? separatorPadding;
  const TimeTable({
    super.key,
    this.separatorPadding,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = HomePageCubit.get(context);
    return BlocBuilder<HomePageCubit, HomePageState>(
      builder: (context, state) => cubit.model == null
          ? const LectureTimeTableShimmer()
          : model.data!.isEmpty
              ? Column(
                  children: [
                    LottieBuilder.asset(
                      CustomAnimation.noData,
                      height: 300.h,
                      width: 300.w,
                    ),
                    Text(
                      "لا يوجد مواعيد",
                      style: MainTextStyle.boldTextStyle(fontSize: 16).copyWith(
                        color: MainColors.black,
                      ),
                    ).center(),
                  ],
                )
              : ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Column(
                    children: [
                      LectureTimeTableContainer(
                        index: index,
                        model: model,
                      ),
                      index == model.data!.length - 1 ? 16.ph : 0.ph,
                    ],
                  ),
                  itemCount: model.data?.length ?? 0,
                  separatorBuilder: (context, index) => SizedBox(
                    height: separatorPadding ?? 16.h,
                  ),
                ),
    );
  }
}
