import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/question_bank/view/widget/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/view/widget/question_item.dart';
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
                QuestionTitleItem(
                  btnWidth1: 65.w,
                  btnWidth2: 75.w,
                  text1Btn: "مقالي",
                  text2Btn: "متوسط",
                ),
                // 4.ph,
                const QuestionAreaItem(
                  qText: "ما هي أهم العوامل المؤثرة في التغير المناخي ؟",
                ),
                16.ph,
                const AnswerTextWidget(),
                // 8.ph,
                const QuestionAreaItem(
                  // height: 64.h,
                  qText:
                      "لتغير المناخي هو ظاهرة معقدة تتأثر بعدة عوامل رئيسية، تشمل  انبعاثات الغازات الدفيئة ....",
                ),
                32.ph,
                QuestionTitleItem(
                  text2Btn: "صعب جدا",
                  text1Btn: "أختيار من متعدد",
                  btnWidth2: 90.w,
                  btnWidth1: 117.w,
                ),
                // 8.ph,
                const QuestionAreaItem(
                  qText: "ما هو أكبر كوكب في المجموعة الشمسية؟",
                ),
                16.ph,
                const AnswerTextWidget(),
                ...List.generate(
                  answersSymbols.length,
                  (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 6.h),
                      child: InkWell(
                        onTap: () {
                          cubit.changeIndex(index);
                        },
                        child: MultipleChoiceWidget(
                          isSelected: cubit.solIndex == index,
                          symbol: answersSymbols[index],
                        ),
                      ),
                    );
                  },
                ),
                12.ph,
                Text(
                  textAlign: TextAlign.left,
                  "يمكن تعديل الاجابة بالضغط عليها",
                  style: MainTextStyle.mediumTextStyle(
                    color: MainColors.blueTextColor,
                    fontSize: 11,
                  ),
                ),
                32.ph,
                QuestionTitleItem(
                  text1Btn: "صح وخطأ",
                  text2Btn: "صعب ",
                  btnWidth1: 88.w,
                  btnWidth2: 69.w,
                ),
                8.ph,
                const QuestionAreaItem(qText: "الماء يتجمد عند درجة صفر مئوية"),
                16.ph,
                const AnswerTextWidget(),
                8.ph,
                ...List.generate(
                  2,
                  (index) => InkWell(
                    onTap: () {
                      cubit.changeTrueFalseIndex(index);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.w),
                      child: MultipleChoiceWidget(
                        symbol: cubit.trueFalseQ[index],
                        isSelected: cubit.trueFalseIndex == index,
                      ),
                    ),
                  ),
                ),
                16.ph,
                Text(
                  textAlign: TextAlign.left,
                  "حدد الاجابة الصحيحة بالضغط عليها ",
                  style: MainTextStyle.mediumTextStyle(
                    color: MainColors.blueTextColor,
                    fontSize: 11,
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

class AnswerTextWidget extends StatelessWidget {
  const AnswerTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "الاجابة",
      style: MainTextStyle.boldTextStyle(
        fontSize: 12,
        color: MainColors.grayTextColors,
      ),
    );
  }
}
