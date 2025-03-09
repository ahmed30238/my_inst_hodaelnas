import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TextMessageItem extends StatelessWidget {
  final bool isSentText;
  const TextMessageItem({
    super.key,
    required this.isSentText,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isSentText ? TextDirection.rtl : TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageContainer(
            containerHeight: 28.h,
            containerWidth: 28.w,
            shape: BoxShape.circle,
          ),
          8.pw,
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: BoxConstraints(
                  minHeight: 40.h,
                  minWidth: 100.w,
                ),
                decoration: BoxDecoration(
                  color: isSentText
                      ? MainColors.greenTeal
                      : MainColors.formFieldGrayBorderColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(isSentText ? 16.r : 0),
                    topRight: Radius.circular(isSentText ? 0.r : 16.r),
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: Text(
                      ' عليكم اخي برجاء التواصل معي بخصوص طلب ',
                      style: MainTextStyle.boldTextStyle(
                        color: isSentText? MainColors.white : MainColors.blackText,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
              8.ph,
              Text(
                '12/2/2024',
                textAlign: TextAlign.center,
                style: MainTextStyle.regularTextStyle(
                  color: MainColors.grayTextColors,
                  fontSize: 11,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}