import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

final List<ChartData> chartData = [
  ChartData(2010, 35),
  ChartData(2011, 28),
  ChartData(2012, 34),
  ChartData(2013, 32),
  ChartData(2014, 40)
];
LinearGradient gradientColors = LinearGradient(
  colors: [
    Color(0xff00E096).withOpacity(.33),
    Color(0xff00E096).withOpacity(.66),
  ],
  // stops: stops,
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

class ChartExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // final List<Color> color = <Color>[];
    // color.add(Colors.deepOrange);
    // color.add(Colors.deepOrange.shade200);
    // color.add(Colors.deepOrange.shade100);
    // color.add(Colors.white);

    final List<double> stops = <double>[];
    stops.add(0.0);
    stops.add(0.5);
    stops.add(1.0);
    stops.add(0);
    stops.add(0);

    return Scaffold(
      body: Center(
        child: StatsArea(chartData: chartData, gradientColors: gradientColors),
      ),
    );
  }
}

class StatsArea extends StatelessWidget {
  const StatsArea({
    super.key,
    required this.chartData,
    required this.gradientColors,
  });

  final List<ChartData> chartData;
  final LinearGradient gradientColors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h,
      width: 369.w,
      child: SfCartesianChart(
        primaryYAxis: const CategoryAxis(
          isVisible: false,
        ),
        primaryXAxis: const CategoryAxis(
          isVisible: false,
        ),
        series: <CartesianSeries>[
          AreaSeries<ChartData, double>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.x,
            yValueMapper: (ChartData data, _) => data.y,
            initialIsVisible: true,
            markerSettings: MarkerSettings(
                isVisible: true,
                width: 5.w,
                height: 5.w,
                color: const Color(0xff07E098),
                borderColor: const Color(0xff07E098),
                shape: DataMarkerType.circle),
            gradient: gradientColors,
            color: const Color(0xff07E098),
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y);
  final double x;
  final double y;
}

// class ChartData {
//   ChartData(this.x, this.y);
//   final String x;
//   final double y;
// }

class SalesData {
  final String month;
  final double sales;

  SalesData(this.month, this.sales);
}
