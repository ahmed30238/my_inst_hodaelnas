import 'package:custom_calender_picker/custom_calender_picker.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FillingDataBody extends StatelessWidget {
  const FillingDataBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        TitledFormFieldItem(
          titleText: "عنوان التسليم",
          formfieldHintText: "مثال : ",
          iconWidget: 0.ph,
          enabledBorder: const UnderlineInputBorder(),
          focusedBorder: const UnderlineInputBorder(),
        ),
        20.ph,
        TitledFormFieldItem(
          titleText: "نص التسليم",
          formfieldHintText: "مثال : ",
          iconWidget: 0.ph,
          enabledBorder: const UnderlineInputBorder(),
          focusedBorder: const UnderlineInputBorder(),
        ),
        20.ph,
        TitledFormFieldItem(
          titleText: "الموعد النهائي للتسليم",
          formfieldHintText: "مثال : ",
          iconWidget: 0.ph,
          suffIcon: InkWell(
            onTap: () {
              showModalSheet(
                minHeight: 600.h,
                isFixedSize: true,
                maxHeight: 600.h,
                context,
                widget: CustomCalenderPicker(
                  returnDateType: ReturnDateType.range,
                  
                  // initialDateRange: rangeDateTime,
                  // calenderThema: CalenderThema.dark,
                  rangeColor: Colors.grey.withOpacity(.3),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                    bottom: Radius.zero,
                  ),
                ),
              );
              // showDatePicker(
              //   context: context,
              //   firstDate: DateTime.now(),
              //   barrierDismissible: true,
              //   builder: (context, child) => CustomCalenderPicker(
              //       returnDateType: ReturnDateType.range,
              //       // initialDateRange: rangeDateTime,
              //       // calenderThema: CalenderThema.dark,
              //       rangeColor: Colors.grey.withOpacity(.3),
              //       borderRadius: const BorderRadius.vertical(
              //         top: Radius.circular(20),
              //         bottom: Radius.zero,
              //       ),
              //     ),

              //   // builder: (context, child) => Text("dpasdas"),
              //   lastDate: DateTime(2026),
              // );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SvgPicture.asset(
                MyImages.calender,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
