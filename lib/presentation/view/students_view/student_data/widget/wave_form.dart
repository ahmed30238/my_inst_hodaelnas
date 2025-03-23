import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class WaveformWidget extends StatelessWidget {
  final List<double> audioData;

  const WaveformWidget({super.key, required this.audioData});

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      primaryXAxis: const NumericAxis(isVisible: false),
      primaryYAxis: const NumericAxis(isVisible: false),
      indicators: const [],
      margin: EdgeInsets.symmetric(vertical: 20.h),
      // isTransposed: true,
      
      series: <CartesianSeries<double, double>>[
        LineSeries<double, double>(
          dataSource: audioData,
          // isVisibleInLegend: false,
          // initialIsVisible: false,

          xValueMapper: (double data, int index) => index.toDouble(),
          yValueMapper: (double data, _) => data,
          color: MainColors.redWaveColor,
        ),
      ],
    );
  }
}

