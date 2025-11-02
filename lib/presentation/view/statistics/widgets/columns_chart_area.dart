import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ColumnsChartArea extends StatelessWidget {
  const ColumnsChartArea({super.key, required this.data});

  final List<BarChartData> data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 800.w,
      height: 250.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(
            height: 250.h,
            width: 800.w,
            child: Row(
              // scrollDirection: Axis.horizontal,
              children: [
                Expanded(
                  child: SfCartesianChart(
                    primaryXAxis: CategoryAxis(
                      isInversed: true,
                      isVisible: true,
                      labelStyle: MainTextStyle.boldTextStyle(fontSize: 12),
                    ),
                    primaryYAxis: const CategoryAxis(
                      isVisible: false,
                      labelAlignment: LabelAlignment.center,
                      edgeLabelPlacement: EdgeLabelPlacement.shift,
                    ),
                    series: <CartesianSeries<BarChartData, String>>[
                      ColumnSeries<BarChartData, String>(
                        spacing: .3,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(5.r),
                          topRight: Radius.circular(5.r),
                        ),
                        dataSource: data,
                        xValueMapper: (BarChartData data, _) => data.x,
                        yValueMapper: (BarChartData data, _) => data.y,
                        name: 'Gold',
                        color: MainColors.success,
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
