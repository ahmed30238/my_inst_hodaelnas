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

class SplieChartData {
  SplieChartData(this.x, this.y);
  final String x;
  final double? y;
}

final List<SplieChartData> splineAreaChartData = <SplieChartData>[
  SplieChartData('يناير', 40),
  SplieChartData('فبراير', 15),
  SplieChartData('مارس', 20),
  SplieChartData('ابريل', 18),
  SplieChartData('مايو', 14),
  SplieChartData('يونيو', 14),
  SplieChartData('يوليو', 15),
  SplieChartData('اغسطس', 16),
  SplieChartData('سبتمبر', 17),
  SplieChartData('اكتوبر', 18),
  SplieChartData('نوفمبر', 19),
  SplieChartData('ديسمبر', 20),
];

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
