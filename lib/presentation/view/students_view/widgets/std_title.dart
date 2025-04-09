import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentTitle extends StatelessWidget {
  final String name;
  final String age;
  final String image;
  const StudentTitle({
    super.key,
    required this.name,
    required this.age,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageContainer(
            image: image,
            containerWidth: 40.w,
            containerHeight: 40.h,
            radius: 16.r,
          ),
          8.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blackText,
                  ),
                ),
                4.ph,
                Text(
                  age,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 12,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
