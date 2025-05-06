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
      // appBar: cubit.appBarList[cubit.pageIndex],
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
                    // areaHeight: 304.h,
                    // titleWidth: 185.w,
                    myIndex: 0, // 0,1,2
                    // : cubit.difficultyRateIndex, //0,1,2,3,4
                    label: List.generate(QuestionType.values.length,
                        (index) {
                      final element = QuestionType.values[index];

                      return ChooseLabelContainer(
                        onTap: () => cubit.changeQTypeIndex(element),
                        isSelected: element == cubit.questionType,
                        label: element.title,
                      );
                    }).toList(),
                    title: "أختر نوع السؤال",
                  ),
                  QuestionSpecificationSelectionContainer(
                    areaHeight: 304.h,
                    titleWidth: 185.w,
                    myIndex: 1, // 0,1,2
                    // : cubit.difficultyRateIndex, //0,1,2,3,4
                    label: List.generate(QuestionDifficulityEnum.values.length,
                        (index) {
                      final element = QuestionDifficulityEnum.values[index];

                      return ChooseLabelContainer(
                        onTap: () => cubit.changeDifficultyRateIndex(element),
                        isSelected: element == cubit.questionDifficulityEnum,
                        label: element.title,
                      );
                    }).toList(),
                    title: "أختر درجة صعوبة السؤال",
                  ),

                  // ListView.separated(
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   shrinkWrap: true,
                  //   itemBuilder: (context, index) {
                  //     return Column(
                  //       children: [
                  //         QuestionSpecificationSelectionContainer(
                  //           areaHeight: index == 0 ? null : 304.h,
                  //           titleWidth: index == 0 ? null : 185.w,
                  //           myIndex: index, // 0,1,2
                  //           // : cubit.difficultyRateIndex, //0,1,2,3,4
                  //           label: index == 0
                  //               ? []
                  //               : List.generate(
                  //                   QuestionDifficulityEnum.values.length,
                  //                   (index) {
                  //                     final element = QuestionDifficulityEnum.values[index];

                  //                     return ChooseLabelContainer(
                  //                     onTap: () => myIndex == 0
                  //                         ? cubit.changeQTypeIndex(index)
                  //                         : cubit.changeDifficultyRateIndex(
                  //                             index),
                  //                       isSelected: myIndex == 0
                  //                           ? isQTypeSelected
                  //                           : isDificultyLevelSelected,
                  //                       label: label[index],
                  //                     );
                  //                   }).toList(),
                  //           title: index == 0
                  //               ? "أختر نوع السؤال"
                  //               : "أختر درجة صعوبة السؤال",
                  //         ),
                  //         24.ph,
                  //       ],
                  //     );
                  //   },
                  //   separatorBuilder: (context, index) => 8.ph,
                  //   itemCount: 2,
                  // )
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
                // print(cubit.qTypeIndex);
                // print(cubit.difficultyRateIndex);
                cubit.difficultyLevel.add(cubit.questionDifficulityEnum);
                cubit.essayQuestionController.add(TextEditingController());
                // print("cont length ${cubit.essayQuestionController.length}");
                cubit.chosenType.add(cubit.questionType);
                // print(
                //     "diff ${cubit.difficultyRateIndex} type ${cubit.qTypeIndex}");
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

// var qTypesList = [
//   "سؤال مقالي",
//   "إختيار من متعدد",
//   "صح و خطأ",
// ];
// var difficultAverageLIst = [
//   "سهل جدا",
//   "سهل",
//   "متوسط",
//   "صعب",
//   "صعب جدا",
// ];
