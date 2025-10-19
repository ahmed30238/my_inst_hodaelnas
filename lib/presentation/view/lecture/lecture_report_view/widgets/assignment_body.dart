import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureAssignment extends StatelessWidget {
  final int sessionId;

  const LectureAssignment({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    var cubit = LectureReportCubit.get(context);
    return Column(
      children: [
        24.ph,
        Form(
          key: cubit.assignmentFormKey,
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
                controller: cubit.assignmentTextController,
                enabledBorder: const UnderlineInputBorder(),
                focusedBorder: const UnderlineInputBorder(),
              ),
              20.ph,
              GestureDetector(
                onTap: () {
                  showModalSheet(
                    context,
                    isFixedSize: true,
                    maxHeight: 400.h,
                    minHeight: 400.h,
                    widget: CalendarDatePicker(
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2050),
                      onDateChanged: (value) {
                        var formattedDate = formatDateToYearMonthDay(value);
                        cubit.assignmentDeadlineController.text = formattedDate
                            .toString()
                            .substring(0, 11);
                      },
                    ),
                  );
                },
                child: TitledFormFieldItem(
                  enabled: false,
                  titleText: "الموعد النهائي للتسليم",
                  formfieldHintText: "مثال : ",
                  controller: cubit.assignmentDeadlineController,
                  validator: customValidation,
                  iconWidget: 0.ph,
                  suffIcon: InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SvgPicture.asset(MyImages.calender),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomElevatedButton(
            text: "التالي",
            width: 343.w,
            onPressed: () {
              if (!cubit.assignmentFormKey.currentState!.validate()) {
                return;
              }
              cubit.incrementStepperIndex();

              // await cubit.postSessionAssignment(
              //   sessionId: sessionId,
              //   context: context,
              // );
            },
            color: MainColors.primary,
            radius: 16.r,
            child: cubit.postSessionAssignmentLoader
                ? const CircularProgressIndicator.adaptive()
                : null,
          ),
        ),
        32.ph,
      ],
    );
  }
}
