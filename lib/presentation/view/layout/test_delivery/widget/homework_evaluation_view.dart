import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/component/question_an_sol_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/lecture/widgets/student_change_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWorkEvaluationView extends StatelessWidget {
  const HomeWorkEvaluationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitleFontSize: 15,
        mainTitle: "واجب الرياضيات للصف السادس الإبتدائي",
        leadingText: "الإختبارات",
        customTitleWidth: 169.w,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                24.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 80.w,
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text(
                              "بيانات الطالب",
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: MainColors.grayTextColors,
                              ),
                            ),
                          ),
                          8.ph,
                          SizedBox(
                            width: 108.57.w,
                            child: Row(
                              children: [
                                ImageContainer(
                                  shape: BoxShape.circle,
                                  image: MyImages.persona,
                                  containerHeight: 24.h,
                                  containerWidth: 24.w,
                                ),
                                8.pw,
                                Text(
                                  "أحمد أيمن",
                                  style:
                                      MainTextStyle.boldTextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      16.pw,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 80.w,
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text(
                              "إسم الإختبار",
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: MainColors.grayTextColors,
                              ),
                            ),
                          ),
                          8.ph,
                          SizedBox(
                            child: Text(
                              "واجب الرياضيات للصف السادس الإبتدائي",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      )
                    ],
                  ).center(),
                ),
                44.ph,
                Text(
                  "الأسئلة و الإجابات",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ).symPadding(horizontal: 16.w),
                12.ph,
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) =>
                      const QuestionAndSolutionContainer(),
                  separatorBuilder: (context, index) => 16.ph,
                  itemCount: 2,
                ),
              ],
            ),
          ),
          8.ph,
          StudentsChangeItem(
            height: 75.h,
            containerColor: MainColors.formFieldgrayfillColor,
          ),
        ],
      ),
    );
  }
}
