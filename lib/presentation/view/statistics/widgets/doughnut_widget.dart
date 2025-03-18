import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DoughnutWidget extends StatelessWidget {
  const DoughnutWidget({
    super.key,
    required this.chartData,
  });

  final List<DoughnutChartData> chartData;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SfCircularChart(
          series: <CircularSeries>[
            DoughnutSeries<DoughnutChartData, String>(
              strokeWidth: 10,
              dataSource: chartData,
              xValueMapper: (DoughnutChartData data, _) => data.x,
              yValueMapper: (DoughnutChartData data, _) => data.y,
              pointColorMapper: (datum, index) => doughnutColors[index],

            ),
          ],
        ),
        Column(
          children: [
            Text(
              "${80 + 47 + 28 + 9}",
              style: MainTextStyle.boldTextStyle(fontSize: 25),
            ),
            Text(
              "محاضرة",
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
          ],
        )
      ],
    );
  }
}
