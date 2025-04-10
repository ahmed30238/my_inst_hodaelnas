import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/the_exam/the_exam_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/test_container_content_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExamView extends StatelessWidget {
  const ExamView({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = TheexamCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "إمتحان الصف  السادس الإبتدائي",
        leadingText: "عودة",
        isCenterTitle: true,
        onLeadinTap: () => Navigator.pop(context),
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SvgPicture.asset(
              MyImages.verticalDots,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                16.ph,
                const TestContainerContentWidget(
                  status: "",
                  titleText: "تفاصيل الإختبار",
                ),
                32.ph,
                Text(
                  "الاسالة والاجابات",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
                8.ph,
                EssayQuestionWidget(controller: TextEditingController(),),
                32.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => MultipleChoiseAreaWidget(
                    level: "صعب",
                    type: "مقالي",
                    controller: TextEditingController(),
                    choices: List.generate(
                      answersSymbols.length,
                      (index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 6.h),
                          child: InkWell(
                            onTap: () => cubit.changeIndex(index),
                            child: MultipleChoiceWidget(
                                                            controller: TextEditingController(),

                              isSelected: cubit.solIndex == index,
                              symbol: answersSymbols[index],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                32.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => TrueFalseQuestionAreaWidget(
                    controller: TextEditingController(),
                    choices: List.generate(
                      2,
                      (index) {
                        return InkWell(
                          onTap: () => cubit.changeTrueFalseIndex(index),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.w),
                            child: MultipleChoiceWidget(
                              controller: TextEditingController(),
                              symbol: answersSymbols[index],
                              isSelected: index == cubit.trueFalseIndex,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                8.ph,
              ],
            ),
          ),
          8.ph,
          CustomElevatedButton(
            text: "عرض",
            color: MainColors.blueTextColor,
            elevatedButtonWidth: 343.w,
            elevatedButtonheight: 48.h,
            radius: 16.r,
            onPressed: () {
              Navigator.pushNamed(context, RoutePaths.homeworkEvaluationPath);
            },
          ),
          32.ph,
        ],
      ),
    );
  }
}
