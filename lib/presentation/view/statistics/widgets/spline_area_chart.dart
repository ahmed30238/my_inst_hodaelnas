import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/statistics_screen.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class SplineAreaChart extends StatelessWidget {
  const SplineAreaChart({
    super.key,
    required this.splineAreaChartData,
  });

  final List<SplieChartData> splineAreaChartData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 800.w,
      height: 300.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(
            height: 300.h,
            width: 800.w,
            child: Row(
              children: [
                Expanded(
                  child: SfCartesianChart(
                    // isTransposed: true,
                    primaryYAxis: const CategoryAxis(
                      isVisible: false,
                      // interval: 0,
                    ),
                    primaryXAxis: CategoryAxis(
                      isInversed: true,
                      labelStyle: MainTextStyle.mediumTextStyle(fontSize: 12),
                    ),
                    series: <CartesianSeries>[
                      SplineAreaSeries<SplieChartData, String>(
                        gradient: gradientColors,
                        dataSource: splineAreaChartData,
                        xValueMapper: (SplieChartData data, _) => data.x,
                        yValueMapper: (SplieChartData data, _) => data.y,
                        color: MainColors.greenTeal,
                        markerSettings: const MarkerSettings(
                          isVisible: true,
                          shape: DataMarkerType.circle,
                          color: MainColors.greenTeal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}