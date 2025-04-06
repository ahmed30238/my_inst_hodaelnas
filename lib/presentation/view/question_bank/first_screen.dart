import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                32.ph,
                 EssayQuestionWidget(
                  controller: TextEditingController(),
                 ),
                32.ph,
                MultipleChoiseAreaWidget(
                  controller: TextEditingController(),
                  choices: List.generate(
                    answersSymbols.length,
                    (index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 6.h),
                        child: InkWell(
                          onTap: () => cubit.changeIndex(index),
                          child: MultipleChoiceWidget(
                            isSelected: cubit.solIndex == index,
                            controller: TextEditingController(),
                            symbol: answersSymbols[index],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                32.ph,
                TrueFalseQuestionAreaWidget(
                  controller: TextEditingController(),
                  choices: List.generate(
                    2,
                    (index) {
                      return InkWell(
                        onTap:() =>  cubit.changeTrueFalseIndex(index),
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
                32.ph,
              ],
            ),
          ),
          8.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomElevatedButton(
                  onPressed: () {
                    cubit.incrementStepperIndex();
                  },
                  text: "التالي",
                  elevatedButtonheight: 46.h,
                  elevatedButtonWidth: 167.5,
                  color: MainColors.blueTextColor,
                  textColor: Colors.white,
                  radius: 16.r,
                ),
                8.pw,
                CustomElevatedButton(
                  onPressed: () {},
                  text: "اعادة الاختيار",
                  elevatedButtonheight: 46.h,
                  elevatedButtonWidth: 167.5,
                  color: MainColors.white,
                  textColor: MainColors.blueTextColor,
                  radius: 16.r,
                  borderColor: MainColors.blueTextColor,
                ),
              ],
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
