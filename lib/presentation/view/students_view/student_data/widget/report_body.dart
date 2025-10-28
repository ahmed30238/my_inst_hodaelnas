import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/presentation/controller/students/students_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/report_item.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/component/custom_animation.dart';
import '../../../../../core/helper_methods/helper_methods.dart';
import '../../../../../core/theme/colors/main_colors.dart';
import '../../../../../core/theme/text_styles.dart/styles.dart';

class ReportBody extends StatelessWidget {
  final GeneralReportsEntity? getSessionReportsEntity;
  final ScrollController scrollController;

  final StudentsCubit cubit;

  const ReportBody({
    super.key,
    required this.cubit,
    this.getSessionReportsEntity,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    if (getSessionReportsEntity?.data?.isEmpty == true) {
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
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ).copyWith(color: MainColors.onPrimary),
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      controller: scrollController,
      // shrinkWrap: true,
      itemBuilder: (context, index) {
        final report = getSessionReportsEntity?.data?[index];
        return ReportItem(
          description: formatDateToYearMonthDay(
            report?.createdAt ?? DateTime.now(),
          ).substring(0, 10),
          title:
              "تقرير للطالب ${report?.reportForName} من المعلم ${report?.reportMakerName}",
          onTap: () => Navigator.pushNamed(
            context,
            RoutePaths.lectureReportDetailsView,
            arguments: {"index": index, "cubit": cubit},
          ),
        );
      },
      separatorBuilder: (context, index) => const SeparatedWidget(),
      itemCount: getSessionReportsEntity?.data?.length ?? 0,
    );
  }
}
