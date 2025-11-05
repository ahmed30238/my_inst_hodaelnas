import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ProfitsChartBody extends StatelessWidget {
  const ProfitsChartBody({super.key});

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
                    // axes: [],
                    // annotations: [],
                    margin: EdgeInsets.zero,
                    // indicators: [],
                    onChartTouchInteractionDown: (tapArgs) {
                      // print(tapArgs.position.dx.toString());
                      // print(tapArgs.position.dy.toString());
                    },
                    crosshairBehavior: CrosshairBehavior(
                      lineWidth: 0,
                      enable: false,
                    ),
                    enableMultiSelection: false,
                    enableSideBySideSeriesPlacement: false,
                    primaryYAxis: CategoryAxis(
                      arrangeByIndex: true,
                      axisLabelFormatter: (axisLabelRenderArgs) =>
                          ChartAxisLabel(
                            axisLabelRenderArgs.text,
                            MainTextStyle.boldTextStyle(fontSize: 10),
                          ),
                      crossesAt: 0,
                      labelPosition: ChartDataLabelPosition.inside,

                      // isVisible: false,

                      // axisBorderType: AxisBorderType.withoutTopAndBottom,
                    ),
                    primaryXAxis: CategoryAxis(
                      // crossesAt: 1,
                      labelPosition: ChartDataLabelPosition.outside,
                      isVisible: true,
                      isInversed: true,
                      labelStyle: MainTextStyle.mediumTextStyle(fontSize: 12),
                    ),
                    series: <CartesianSeries>[
                      SplineAreaSeries<SplieChartData, String>(
                        gradient: LinearGradient(
                          colors: [MainColors.primary, MainColors.background],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        dataSource: splineAreaChartData,
                        xValueMapper: (SplieChartData data, _) => data.x,
                        yValueMapper: (SplieChartData data, _) => data.y,
                        color: MainColors.primary,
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
