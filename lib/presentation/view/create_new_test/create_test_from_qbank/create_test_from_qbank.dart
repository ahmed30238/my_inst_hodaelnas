import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/account_data/account_data_view.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/custom_stepper.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/difficulty_level.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreateTestFromQuestionsBank extends StatelessWidget {
  const CreateTestFromQuestionsBank({super.key});

  @override
  Widget build(BuildContext context) {
    var programs = [
      "proram1",
      "proram2",
      "proram3",
    ];
    var cubit = CreateNewTestCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "إنشاء إختبار من بنك أسئلة",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<CreateNewTestCubit, CreateNewTestState>(
            builder: (context, state) {
              return CustomStepper(cubit: cubit);
            },
          ),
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
              return DifficultyLevelWidget(cubit: cubit);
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
          54.ph,
          CustomElevatedButton(
            text: "إختيار",
            onPressed: () {},
            color: MainColors.blueTextColor,
            radius: 16.r,
          ),
          32.ph,
          const SizedBox(height: 10,child: Text("data"),)
        ],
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
  "بالغ الصعوبة",
];
