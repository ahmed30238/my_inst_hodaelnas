import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportFormBody extends StatelessWidget {
  const ReportFormBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = LecturereportCubit.get(context);

    return Column(
      children: [
        24.ph,

        16.ph,
        TitledFormFieldItem(
          titleText: "سؤال 1",
          iconWidget: 0.ph,
          formfieldHintText: 'مثال :',
        ),
        32.ph,
        TitledFormFieldItem(
          titleText: "سؤال 1",
          iconWidget: 0.ph,
          formfieldHintText: 'مثال :',
        ),
        32.ph,
        TitledFormFieldItem(
          titleText: "سؤال 1",
          maxLines: 5,
          iconWidget: 0.ph,
          formfieldHintText: 'مثال :',
        ),
        const Spacer(),
        CustomElevatedButton(
          color: MainColors.blueTextColor,
          elevatedButtonWidth: 343.w,
          elevatedButtonheight: 48.h,
          radius: 16.r,
          text: "التالي",
          onPressed: () {
            showModalSheet(
              isFixedSize: true,
              minHeight: 161.h,
              maxHeight: 162.h,
              context,
              widget: CustomBottomSheetDesign(
                height: 161.h,
                widget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    24.ph,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Text(
                        "هل تريد إنشاء تسليم ؟",
                        style: MainTextStyle.boldTextStyle(
                            fontSize: 14, color: MainColors.blackText),
                      ),
                    ),
                    12.ph,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomElevatedButton(
                          color: MainColors.blueTextColor,
                          radius: 16.r,
                          elevatedButtonWidth: 167.5.w,
                          text: "نعم",
                          onPressed: () {
                            back(context);
                            cubit.incrementStepperIndex(
                              // noAssignment: true,
                            );
                          },
                        ),
                        8.pw,
                        CustomElevatedButton(
                          color: MainColors.blueTextColor,
                          radius: 16.r,
                          elevatedButtonWidth: 167.5.w,
                          text: "لا",
                          onPressed: () {
                            back(context);
                            cubit.incrementStepperIndex(
                              noAssignment: true,
                            );
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
        32.ph,
      ],
    );
  }
}
