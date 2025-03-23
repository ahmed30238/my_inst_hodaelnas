import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/difficulty_level.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QBankAppBarModel {
  final String mainTitle;
  final String leadingTitle;

  QBankAppBarModel({required this.mainTitle, required this.leadingTitle});
}

var qBankAppBarModelList = [
  QBankAppBarModel(mainTitle: "mainTitle", leadingTitle: "leadingTitle"),
  QBankAppBarModel(
      mainTitle: "إنشاء إختبار من بنك أسئلة", leadingTitle: "عودة"),
  QBankAppBarModel(mainTitle: "بنك الأسئلة", leadingTitle: "عودة"),
  QBankAppBarModel(mainTitle: " نشر الإختبار", leadingTitle: "بنك الأسئلة"),
];

class CreateTestFromQuestionsBank extends StatelessWidget {
  const CreateTestFromQuestionsBank({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => Scaffold(
        backgroundColor: MainColors.white,
        appBar: CustomAppBar(
          leadingCustomWidth: 105.w,
          isCenterTitle: true,
          mainTitle: qBankAppBarModelList[cubit.stepperIndex].mainTitle,
          leadingText: qBankAppBarModelList[cubit.stepperIndex].leadingTitle,
          leadingIcon: Icons.arrow_back_ios,
          onLeadinTap: cubit.stepperIndex > 1
              ? () => cubit.decrementStepperIndex()
              : () => Navigator.pop(context),
        ),
        body: Column(
          children: [
            8.ph,
            BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
              builder: (context, state) {
                return CustomStepper(
                  stepperBars: 4,
                  stepperIndex: cubit.stepperIndex,
                );
              },
            ),
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) => Expanded(
                child: cubit.screens[cubit.stepperIndex],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CreateTestFromQuestionBankBody extends StatelessWidget {
  const CreateTestFromQuestionBankBody({
    super.key,
    required this.programs,
  });

  final List<String> programs;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              40.ph,
              TitledDropDownField(
                items: programs.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        value,
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                hintText: "أختر البرنامج",
                title: "أختر البرنامج التابع لهذا الإختبار",
              ),
              40.ph,
              const TitledFormFieldItem(
                titleText: "أختر عدد الأسئلة",
                formfieldHintText: "أدخل عدد الأسئلة هنا",
                iconWidget: Text(""),
              ),
              40.ph,
              const TitledFormFieldItem(
                titleText: "الدرجة النهائية للإختبار",
                formfieldHintText: "أدخل الدرجة النهائية للإختبار هنا",
                iconWidget: Text(""),
              ),
              40.ph,
              Text(
                "مدي صعوبة الأسئلة",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: MainColors.blackText,
                ),
              ),
              8.ph,
              BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
                builder: (context, state) {
                  return DifficultyLevelWidget(
                      cubit: CreateNewTestCubit.get(context));
                },
              ),
              40.ph,
              TitledFormFieldItem(
                iconWidget: 0.ph,
                titleText: "الموعد النهائي للتسليم",
                formfieldHintText: "مثال : ",
                suffIcon: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: SvgPicture.asset(
                    MyImages.calender,
                  ),
                ),
              ),
            ],
          ),
        ),
        8.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomElevatedButton(
            elevatedButtonheight: 48.h,
            text: "إختيار",
            onPressed: () {
              CreateNewTestCubit.get(context).incrementStepperIndex();
            },
            color: MainColors.blueTextColor,
            radius: 16.r,
          ),
        ),
        32.ph,
      ],
    );
  }
}

var hardAverage = [
  "سهل جدا",
  "سهل",
  "متوسط",
  "صعب ",
  "صعب جدا",
  "بالغ الصعوبة",
];
