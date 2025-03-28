import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBegininng extends StatelessWidget {
  // final TextEditingController controller;

  const CreateTestFromBegininng({
    super.key,
    // required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "إنشاء إختبار من البداية",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                32.ph,
                QuestionTitleItem(
                  withOutBtn: true,
                  text1Btn: "",
                  text2Btn: "",
                  btnWidth1: 50.w,
                  btnWidth2: 50.w,
                ),
                8.ph,
                QuestionAreaItem(
                  controller: TextEditingController(),
                  qText:
                      "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 62.w,
                    child: CustomMaterialButton(
                      text: "أختر",
                      onPressed: () {
                        Navigator.pushNamed(
                          arguments: cubit,
                          context,
                          RoutePaths.questionSpecificationsScreen,
                        );
                      },
                      radius: 8.r,
                      width: 62.w,
                      height: 29.h,
                      color: MainColors.lightblue,
                      textColor: MainColors.blueTextColor,
                    ),
                  ),
                )
              ],
            ),
          ),
          8.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomElevatedButton(
              text: "نشر",
              onPressed: () {
                showAdaptiveDialog(
                  context: context,
                  builder: (context) => CustomDialog(
                    title: "لا يمكن النشر ",
                    subTitle: "برجاء إختيار علي الأقل سوال وإجابة",
                    width: 298.w,
                    height: 282.h,
                    image: MyImages.randomPaperBag,
                  ),
                );
              },
              radius: 16.r,
              elevatedButtonheight: 48.h,
              color: MainColors.blueTextColor,
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
