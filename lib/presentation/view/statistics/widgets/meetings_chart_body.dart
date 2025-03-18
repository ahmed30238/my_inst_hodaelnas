import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/statistics/widgets/spline_area_chart.dart';
import 'package:eazifly/presentation/view/statistics/widgets/student_stats_body.dart';
import 'package:flutter/material.dart';

class MeetingsChartBody extends StatelessWidget {
  const MeetingsChartBody({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        const ChartExplanationRow(
          titlText: "إجمالي عدد اللقاءات",
          numberTitle: "لقاء",
          numberText: "143   ",
          percentText: "1.53",
        ),
        SplineAreaChart(splineAreaChartData: splineAreaChartData),
      ],
    );
  }
}




