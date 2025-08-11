import 'package:eazifly/core/component/custom_rich_text.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/widgets/columns_chart_area.dart';
import 'package:eazifly/presentation/view/statistics/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/statistics/widgets/icon_text_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentStatsBody extends StatelessWidget {
  const StudentStatsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        16.ph,
        const ChartExplanationRow(
          numberTitle: "طالب",
          percentText: "1.53",
          numberText: "1243",
          titlText: "اجمالي الطلاب",
        ),
        10.ph,
        ColumnsChartArea(data: columnChartData),
      ],
    );
  }
}

class ChartExplanationRow extends StatelessWidget {
  final String titlText;
  final String numberText;
  final String numberTitle;
  final String percentText;
  const ChartExplanationRow({
    super.key,
    required this.numberText,
    required this.titlText,
    required this.percentText,
    required this.numberTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titlText,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.onSurfaceSecondary,
            ),
          ),
          CustomRichText(
            text1: numberText,
            text1Style: MainTextStyle.boldTextStyle(
              fontSize: 18,
              color: MainColors.onSecondary,
            ),
            text2Style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.onSurfaceSecondary,
            ),
            
            text2: numberTitle,
          ),
          SizedBox(
            width: 60.w,
            child: IconTextRow(
              icon: MyImages.risingArrow,
              text: percentText,
              iconColor: MainColors.success,
              textStyle: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.success,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
