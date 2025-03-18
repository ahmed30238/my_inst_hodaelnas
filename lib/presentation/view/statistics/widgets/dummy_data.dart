import 'dart:ui';

import 'package:eazifly/core/theme/colors/main_colors.dart';

final List<Color> doughnutColors = [
  MainColors.blueTextColor,
  MainColors.greenTeal,
  MainColors.yellow,
  MainColors.red,
];

class DoughnutChartData {
  DoughnutChartData(this.x, this.y, this.size);
  final String x;
  final double y;
  final String size;
}

final List<DoughnutChartData> doughnutChartDataList = [
  DoughnutChartData('Finished', 80, '70%'),
  DoughnutChartData('Coming', 47, '60%'),
  DoughnutChartData('Missed', 28, '52%'),
  DoughnutChartData('Cancelled', 9, '40%')
];

class BarChartData {
  BarChartData(this.x, this.y);

  final String x;
  final double y;
}

final List<BarChartData> columnChartData = [
  BarChartData('يناير', 12),
  BarChartData('فبراير', 15),
  BarChartData('مارس', 30),
  BarChartData('ابريل', 6.4),
  BarChartData('مايو', 14),
  BarChartData('يونيو', 14),
  BarChartData('يوليو', 15),
  BarChartData('اغسطس', 16),
  BarChartData('سبتمبر', 17),
  BarChartData('اكتوبر', 18),
  BarChartData('نوفمبر', 19),
  BarChartData('ديسمبر', 20),
];
