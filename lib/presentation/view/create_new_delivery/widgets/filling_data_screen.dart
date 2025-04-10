import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FillingDataBody extends StatefulWidget {
  const FillingDataBody({super.key});

  @override
  State<FillingDataBody> createState() => _FillingDataBodyState();
}

class _FillingDataBodyState extends State<FillingDataBody> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreatenewdeliveryCubit.get(context);
    return Form(
      key: cubit.formKey,
      child: ListView(
        children: [
          TitledFormFieldItem(
            titleText: "عنوان التسليم",
            formfieldHintText: "مثال : ",
            controller: cubit.deliveryAddressController,
            iconWidget: 0.ph,
            validator: customValidation,
            enabledBorder: const UnderlineInputBorder(),
            focusedBorder: const UnderlineInputBorder(),
          ),
          20.ph,
          TitledFormFieldItem(
            titleText: "نص التسليم",
            formfieldHintText: "مثال : ",
            iconWidget: 0.ph,
            validator: customValidation,
            controller: cubit.deliveryTextController,
            enabledBorder: const UnderlineInputBorder(),
            focusedBorder: const UnderlineInputBorder(),
          ),
          20.ph,
          TitledFormFieldItem(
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
                      cubit.deadlineController.text = formattedDate;
                    },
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
      ),
    );
  }
}


