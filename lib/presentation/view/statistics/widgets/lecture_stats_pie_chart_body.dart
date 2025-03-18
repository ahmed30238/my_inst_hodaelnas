import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/statistics/widgets/doughnut_explanation_item.dart';
import 'package:eazifly/presentation/view/statistics/widgets/doughnut_widget.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:flutter/material.dart';

class LectureStatsBody extends StatelessWidget {
  const LectureStatsBody({
    super.key,
  });

  @override
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DoughnutWidget(chartData: doughnutChartDataList),
        const DoughnutExplanationItem(
          dotColor: MainColors.blueTextColor,
          lecState: "انتهت",
          numberText: "80 محاضرة",
          percent: "60%",
        ),
        const DoughnutExplanationItem(
          dotColor: MainColors.greenTeal,
          lecState: "قادمة",
          numberText: "47 محاضرة",
          percent: "29%",
        ),
        const DoughnutExplanationItem(
          dotColor: MainColors.yellow,
          lecState: "فائتة",
          numberText: "28 محاضرة",
          percent: "16%",
        ),
        const DoughnutExplanationItem(
          dotColor: MainColors.red,
          lecState: "ملغية",
          numberText: "9 محاضرة",
          percent: "5%",
        ),
      ],
    );
  }
}
