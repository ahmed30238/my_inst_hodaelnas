import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/widgets/q_specification_selecton_container.dart';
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
      appBar: CustomAppBar(
        mainTitle: "السؤال الأول",
        leadingText: "إنشاء إختبار",
        leadingCustomWidth: 105.w,
        isCenterTitle: true,
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) => ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  17.ph,
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          QuestionSpecificationSelectionContainer(
                            areaHeight: index == 0 ? null : 304.h,
                            titleWidth: index == 0 ? null : 185.w,
                            myIndex: index, // 0,1,2
                            // : cubit.difficultyRateIndex, //0,1,2,3,4
                            label:
                                index == 0 ? qTypesList : difficultAverageLIst,
                            title: index == 0
                                ? "أختر نوع السؤال"
                                : "أختر درجة صعوبة السؤال",
                          ),
                          24.ph,
                        ],
                      );
                    },
                    separatorBuilder: (context, index) => 8.ph,
                    itemCount: 2,
                  )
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
                print(cubit.qTypeIndex);
                print(cubit.difficultyRateIndex);
                cubit.difficultyLevel
                    .add(difficultAverageLIst[cubit.difficultyRateIndex]);
                cubit.chosenType.add(qTypesList[cubit.qTypeIndex]);
                print("diff ${cubit.difficultyLevel} type ${cubit.chosenType}");
                Navigator.pushNamed(
                  arguments: cubit,
                  context,
                  RoutePaths.chosenQuestionsScreen,
                );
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

var qTypesList = [
  "سؤال مقالي",
  "إختيار من متعدد",
  "صح و خطأ",
];
var difficultAverageLIst = [
  "سهل جدا",
  "سهل",
  "متوسط",
  "صعب",
  "صعب جدا",
];
var qTypesListEn = [
  "text",
  "multiple_choice",
  "true_false",
];
var difficultAverageLIstEn = [
  "very_easy",
  "easy",
  "medium",
  "hard",
  "very_hard",
];
