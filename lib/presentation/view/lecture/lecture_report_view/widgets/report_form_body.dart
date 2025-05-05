import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/stars_widget.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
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
        SizedBox(
          height: 91.h,
          child: Container(
            height: 59.h,
            width: 250.w,
            decoration: BoxDecoration(
              borderRadius: 20.cr,
              color: MainColors.lightblue,
              border: Border.all(
                color: MainColors.blueTextColor,
              ),
            ),
            child: StarsWidget(
              rating: cubit.rate,
              starSize: 40,
              onRatingUpdate: cubit.onUpdateRate,
            ).center(),
          ).center(),
        ),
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
            cubit.incrementStepperIndex();
          },
        ),
        32.ph,
      ],
    );
  }
}
