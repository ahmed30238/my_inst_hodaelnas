import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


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
  const ChartExample({super.key});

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 24.h, right: 16.w, bottom: 8.h),
          child: Text(
            "مؤشر مستوي التقدم",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
            ),
          ),
        ),
        SizedBox(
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
        ),
        36.ph,
         const CustomListTile(
          icon: MyImages.graduationHatFilled,
          subTitle: "52 % من الإجمالي",
          title: "الإختبار 6",
          trailingText: "16 إختبار",
        ),
        8.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: LinearPercentIndicator(
            width: 340.w,
            lineHeight: 6.0.w,
            percent: 0.52,
            backgroundColor: MainColors.lightGray,
            isRTL: true,
            progressColor: MainColors.blueTextColor,
            alignment: MainAxisAlignment.start,
            barRadius: Radius.circular(10.r),
          ),
        ),
        32.ph,
      ],
    );
  }
}




