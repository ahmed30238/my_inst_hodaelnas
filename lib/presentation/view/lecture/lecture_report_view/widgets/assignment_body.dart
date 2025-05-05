import 'package:eazifly/core/component/custom_checkbox.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureAssignment extends StatelessWidget {
  const LectureAssignment({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = LecturereportCubit.get(context);
    return Column(
      children: [
        24.ph,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) => CustomCheckbox(
                value: cubit.addAssignment,
                onChanged: (value) => cubit.onAddAssignment(value ?? false),
              ),
            ),
            Text(
              "هل تود اضافة تسليم",
              style: MainTextStyle.boldTextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) => AnimatedContainer(
            constraints: BoxConstraints(
              maxHeight: cubit.addAssignment ? 452.h : 0,
            ),
            width: double.infinity,
            color: MainColors.veryLightGrayFormField,
            duration: const Duration(
              milliseconds: 300,
            ),
            child: Column(
              children: [
                24.ph,
                TitledFormFieldItem(
                  titleText: "عنوان التسليم",
                  formfieldHintText: "مثال : ",
                  controller: cubit.assignmentAddressController,
                  iconWidget: 0.ph,
                  validator: customValidation,
                  enabledBorder: const UnderlineInputBorder(),
                  focusedBorder: const UnderlineInputBorder(),
                ),
                20.ph,
                TitledFormFieldItem(
                  maxLines: 4,
                  titleText: "نص التسليم",
                  formfieldHintText: "مثال : ",
                  iconWidget: 0.ph,
                  validator: customValidation,
                  // controller: cubit.assignmentTextController,
                  enabledBorder: const UnderlineInputBorder(),
                  focusedBorder: const UnderlineInputBorder(),
                ),
                20.ph,
                TitledFormFieldItem(
                  // enabled: false,
                  titleText: "الموعد النهائي للتسليم",
                  formfieldHintText: "مثال : ",
                  controller: cubit.deadlineController,
                  validator: customValidation,
                  iconWidget: 0.ph,
                  suffIcon: InkWell(
                    onTap: () {
                      showModalSheet(
                        context,
                        widget: CalendarDatePicker(
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2030),
                          onDateChanged: (value) {
                            var formattedDate = formatDate(value);
                            cubit.deadlineController.text =
                                formattedDate.toString().substring(0, 11);
                          },
                        ),
                      );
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
            ),
          ),
        ),
        const Spacer(),
        CustomElevatedButton(
          text: "التالي",
          onPressed: () {
            cubit.incrementStepperIndex();
          },
          color: MainColors.blueTextColor,
          radius: 16.r,
        )
      ],
    );
  }
}
