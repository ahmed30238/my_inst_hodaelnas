import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_delivery/createnewdelivery_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateNewDelivery extends StatelessWidget {
  const CreateNewDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreatenewdeliveryCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => Scaffold(
        appBar: CustomAppBar(
          mainTitle: "إنشاء تسليم  جديد",
          leadingText: "الإختبارات",
          isCenterTitle: true,
          onLeadinTap: cubit.stepperIndex > 0
              ? () => cubit.decrementStepperIndex()
              : () => Navigator.pop(context),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              8.ph,
              CustomStepper(
                rowAlignment: MainAxisAlignment.center,
                centerItemPadding: 8.w,
                stepperBars: 3,
                stepperIndex: cubit.stepperIndex,
              ),
              32.ph,
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  titleTextList[cubit.stepperIndex],
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
              ),
              16.ph,
              Expanded(child: cubit.testScreens[cubit.stepperIndex]),
              8.ph,
              CustomElevatedButton(
                width: 343.w,
                text: cubit.stepperIndex != 2 ? "التالي" : "نشر",
                onPressed: 
                // (){}
                // cubit.postSessionAssignmentLoader
                //     ? () {}
                //     : cubit.stepperIndex == 1
                //         ? () async {
                //             await cubit.postSessionAssignment();
                //             cubit.incrementStepperIndex();
                //             cubit.clearControllers();
                //           }
                        // : 
                        () {
                            cubit.stepperIndex != 2
                                ? cubit.incrementStepperIndex()
                                : showDialog(
                                    context: context,
                                    builder: (context) => const CustomDialog(
                                      title: "title",
                                      image: MyImages.community,
                                      subTitle: "subTitle",
                                    ),
                                  );
                          },
                color: MainColors.blueTextColor,
                radius: 16.r,
                // child: cubit.postSessionAssignmentLoader
                //     ? const CircularProgressIndicator.adaptive()
                //     : null,
              ),
              32.ph,
            ],
          ),
        ),
      ),
    );
  }
}

var titleTextList = [
  "برجاء إختيار البرنامج التابع للإختبار",
  "برجاء ملي البيانات التالية",
  "برجاء إختيار الطلاب التابعين للإختبار",
];
