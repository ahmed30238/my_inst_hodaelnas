import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditVisaCardBottomSheet extends StatelessWidget {
  const EditVisaCardBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheetDesign(
      height: 192.h,
      radius: 16.r,
      width: double.infinity,
      widget: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w,vertical: 20.h
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48.h,
              child: Text(
                "تعديل",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 16,
                ),
              )
            ),
            SizedBox(
              height: 48.h,
              child: Text(
                "حذف",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 16,
                ),
              )
            ),
            SizedBox(
              height: 48.h,
              child: Text(
                "تعيين كمفضل",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 16,
                ),
              )
            ),
          ],
        ),
      ),
    );
  }
}