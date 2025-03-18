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
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "اجمالي الطلاب",
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: MainColors.grayTextColors,
                ),
              ),
              Text(
                "1243 طالب",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: MainColors.blackText,
                ),
              ),
              SizedBox(
                width: 60.w,
                child: IconTextRow(
                  icon: MyImages.risingArrow,
                  text: "1.53",
                  iconColor: MainColors.greenTeal,
                  textStyle: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.greenTeal,
                  ),
                ),
              ),
            ],
          ),
        ),
        10.ph,
        ColumnsChartArea(data: columnChartData),
      ],
    );
  }
}




