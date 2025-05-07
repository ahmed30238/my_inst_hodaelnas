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
      backgroundColor: MainColors.veryLightGrayFormField,
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) => ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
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
                    title: "أختر نوع السؤال",
                  ),
                  QuestionSpecificationSelectionContainer(
                    areaHeight: 304.h,
                    titleWidth: 185.w,
                    // myIndex: 1, // 0,1,2
                    label: List.generate(QuestionDifficulityEnum.values.length,
                        (index) {
                      final element = QuestionDifficulityEnum.values[index];
                      return ChooseLabelContainer(
                        onTap: () => cubit.changeDifficultyRate(element),
                        isSelected: element == cubit.questionDifficulityEnum,
                        label: element.title,
                      );
                    }).toList(),
                    title: "أختر درجة صعوبة السؤال",
                  ),
                ],
              ),
            ),
          ),
          8.ph,
          Container(
            padding: EdgeInsets.only(
              right: 16.w,
              left: 16.w,
              top: 8.h,
              bottom: 32.h,
            ),
            color: MainColors.white,
            child: CustomElevatedButton(
              text: "إختيار",
              onPressed: () {
                cubit.difficultyLevel.add(cubit.questionDifficulityEnum);
                cubit.essayQuestionController.add(TextEditingController());
                cubit.chosenType.add(cubit.questionType);

                cubit.pageController.jumpToPage(0);
              },
              radius: 16,
              color: MainColors.blueTextColor,
            ),
          ),
        ],
      ),
    );
  }
}