import 'dart:developer';

import 'package:custom_calender_picker/custom_calender_picker.dart';
import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/difficulty_level.dart';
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

class CreateTestFromQuestionsBank extends StatefulWidget {
  const CreateTestFromQuestionsBank({super.key});

  @override
  State<CreateTestFromQuestionsBank> createState() =>
      _CreateTestFromQuestionsBankState();
}

class _CreateTestFromQuestionsBankState
    extends State<CreateTestFromQuestionsBank> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    return Scaffold(
      backgroundColor: MainColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomAppBar(
            leadingCustomWidth: 105.w,
            isCenterTitle: true,
            mainTitle: qBankAppBarModelList[cubit.stepperIndex].mainTitle,
            leadingText: qBankAppBarModelList[cubit.stepperIndex].leadingTitle,
            leadingIcon: Icons.arrow_back_ios,
            onLeadinTap: cubit.stepperIndex > 1
                ? () => cubit.decrementStepperIndex()
                : () => Navigator.pop(context),
          ),
        ),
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
    );
  }
}

class CreateTestFromQuestionBankBody extends StatelessWidget {
  const CreateTestFromQuestionBankBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // var programs = ProgramsCubit.get(context).getProgramEntities?.data;
    var cubit = CreateNewTestCubit.get(context);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              40.ph,
              GestureDetector(
                onTap: () {
                  showModalSheet(
                    isFixedSize: true,
                    minHeight: 408.h,
                    maxHeight: 408.h,
                    context,
                    widget: BlocProvider.value(
                      value: cubit,
                      child: const ProgramBottomSheetItem(),
                    ),
                  );
                },
                child: TitledFormFieldItem(
                  enabled: false,
                  // items: [],
                  controller: cubit.programTitleConrtoller,
                  suffIcon: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: SvgPicture.asset(MyImages.arrowDown),
                  ),
                  formfieldHintText: "أختر البرنامج",
                  titleText: "أختر البرنامج التابع لهذا الإختبار",
                  iconWidget: 0.ph,
                ),
              ),
              40.ph,
              // TitledFormFieldItem(
              //   controller: cubit.numberOfQuestionController,
              //   titleText: "أختر عدد الأسئلة",
              //   formfieldHintText: "أدخل عدد الأسئلة هنا",
              //   iconWidget: 0.ph,
              // ),
              // 40.ph,
              TitledFormFieldItem(
                controller: cubit.quizFinalDegreeController,
                titleText: "الدرجة النهائية للإختبار",
                formfieldHintText: "أدخل الدرجة النهائية للإختبار هنا",
                iconWidget: 0.ph,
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
              GestureDetector(
                onTap: () => showModalSheet(
                  minHeight: 400.h,
                  isFixedSize: true,
                  maxHeight: 400.h,
                  context,
                  widget: CalendarDatePicker(
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    onDateChanged: (value) {
                      var formattedDate =
                          "${value.day}-${value.month}-${value.year}";
                      cubit.deadLineController.text = formattedDate;
                    },
                  ),
                ),
                child: TitledFormFieldItem(
                  controller: cubit.deadLineController,
                  enabled: false,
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
              ),
            ],
          ),
        ),
        8.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomElevatedButton(
            elevatedButtonheight: 48.h,
            text:cubit.postQuizLoader? "إختيار" : "sdssdsds",
            onPressed: () {
              cubit.postQuiz();
              // CreateNewTestCubit.get(context).incrementStepperIndex();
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

class ProgramBottomSheetItem extends StatelessWidget {
  const ProgramBottomSheetItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    var model = ProgramsCubit.get(context).getProgramEntities?.data;
    return Container(
      decoration: BoxDecoration(
        borderRadius: 16.cr,
      ),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            cubit.programId = model?[index].id;
            cubit.updateProgramTitle(model?[index].title ?? "");
            log("${cubit.programId}");
            back(context);
          },
          child: SizedBox(
            // height: 40.h,
            child: ListTile(
              // leading: Container(
              //   width: 56.w,
              //   height: 40.h,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(15.r),
              //     image: DecorationImage(
              //       fit: BoxFit.cover,
              //       image: AssetImage(
              //         model?[index].image??"",
              //       ),
              //     ),
              //   ),
              // ),
              title: Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Text(
                  model?[index].title ?? "",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blackText,
                  ),
                ),
              ),
              horizontalTitleGap: 8.w,
              contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              minTileHeight: 0.h,
              minVerticalPadding: 0.h,
            ),
          ),
        ),
        separatorBuilder: (context, index) => 32.ph,
        itemCount: model?.length ?? 0,
      ),
    );
  }
}

var hardAverage = [
  "سهل جدا",
  "سهل",
  "متوسط",
  "صعب ",
  "صعب جدا",
];
