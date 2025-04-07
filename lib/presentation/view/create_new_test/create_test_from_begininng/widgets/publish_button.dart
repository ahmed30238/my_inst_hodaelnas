import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PublishButton extends StatelessWidget {
  const PublishButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: CustomElevatedButton(
        text: "نشر",
        onPressed: () {
          cubit.submitQuestions();
          cubit.postQuestion();
          print(cubit.questions.length);
          // if (cubit.questions.isEmpty) {
          //   showAdaptiveDialog(
          //     context: context,
          //     builder: (context) => CustomDialog(
          //       title: "لا يمكن النشر ",
          //       subTitle: "برجاء إختيار علي الأقل سوال وإجابة",
          //       width: 298.w,
          //       height: 282.h,
          //       image: MyImages.randomPaperBag,
          //     ),
          //   );
          // } else {
          //   if (cubit.programFormKey.currentState!.validate()) {

          //   }
          // }
        },
        radius: 16.r,
        elevatedButtonheight: 48.h,
        color: MainColors.blueTextColor,
      ),
    );
  }
}
