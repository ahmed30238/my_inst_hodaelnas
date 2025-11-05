import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/enums/question_type_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/widgets/q_specification_selecton_container.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/widgets/q_type_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionSpecificationsScreen extends StatelessWidget {
  const QuestionSpecificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      backgroundColor: MainColors.background,
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) => SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    17.ph,
                    QuestionSpecificationSelectionContainer(
                      label: List.generate(QuestionType.values.length, (index) {
                        final element = QuestionType.values[index];
                        return ChooseLabelContainer(
                          onTap: () => cubit.changeQType(element),
                          isSelected: element == cubit.questionType,
                          label: element.title,
                        );
                      }).toList(),
                      title: "إختر نوع السؤال",
                    ),
                    QuestionSpecificationSelectionContainer(
                      areaHeight: 310.h,
                      titleWidth: 185.w,
                      label: List.generate(
                        QuestionDifficulityEnum.values.length,
                        (index) {
                          final element = QuestionDifficulityEnum.values[index];
                          return ChooseLabelContainer(
                            onTap: () => cubit.changeDifficultyRate(element),
                            isSelected:
                                element == cubit.questionDifficulityEnum,
                            label: element.title,
                          );
                        },
                      ).toList(),
                      title: "أختر درجة صعوبة السؤال",
                    ),
                    // إضافة مساحة إضافية للتأكد من عدم تداخل المحتوى مع الزر
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(
              right: 16.w,
              left: 16.w,
              top: 8.h,
              bottom: 32.h,
            ),
            decoration: BoxDecoration(
              color: MainColors.background,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  offset: Offset(0, -2),
                  blurRadius: 8,
                ),
              ],
            ),
            child: CustomElevatedButton(
              text: "إختيار",
              onPressed: () {
                cubit.difficultyLevel.add(cubit.questionDifficulityEnum);
                cubit.essayQuestionController.add(TextEditingController());
                cubit.chosenType.add(cubit.questionType);
                cubit.pageController.jumpToPage(0);
              },
              radius: 16,
              color: MainColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
