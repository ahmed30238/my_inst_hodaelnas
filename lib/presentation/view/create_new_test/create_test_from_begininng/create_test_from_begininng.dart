import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/chosen_questions_screen/wdgets/chosen_qustion_and_answer_container.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/question_specifications_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/program_titled_dropdown.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/publish_button.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBegininng extends StatefulWidget {
  const CreateTestFromBegininng({
    super.key,
  });

  @override
  State<CreateTestFromBegininng> createState() =>
      _CreateTestFromBegininngState();
}

class _CreateTestFromBegininngState extends State<CreateTestFromBegininng> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<CreateTestFromBeginningCubit,
            CreatetestfrombeginningState>(
          builder: (context, state) => cubit.appBars(context)[cubit.pageIndex],
        ),
      ),
      body: PageView.builder(
        itemCount: createTestPageViewScreens.length,
        onPageChanged: (value) {
          cubit.pageChanged(value);
        },
        controller: cubit.pageController,
        itemBuilder: (context, index) => createTestPageViewScreens[index],
      ),
    );
  }
}

var createTestPageViewScreens = [
  const QuestionsListItem(),
  const QuestionSpecificationsScreen(),
];

class QuestionsListItem extends StatelessWidget {
  const QuestionsListItem({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return BlocBuilder<ProgramsCubit, ProgramsState>(
      builder: (context, state) {
        var programs = ProgramsCubit.get(context).getProgramEntities?.data;
        return programs != null
            ? Column(
                children: [
                  Expanded(
                    child: Form(
                      key: cubit.programFormKey,
                      child: ListView(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        children: [
                          40.ph,
                          ProgramDropDownWidget(
                            programs: programs,
                            cubit: cubit,
                          ),
                          32.ph,

                          //! added question
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) =>
                                ChosenQusetionAndAnswerContainer(
                              essayQuestionController:
                                  cubit.essayQuestionController[index],
                              controller: cubit.questionController,
                              difficultyLevel: cubit.difficultyLevel[index],
                              qType: cubit.chosenType[index],
                            ),
                            separatorBuilder: (context, index) => 32.ph,
                            itemCount: cubit.chosenType.length,
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: SizedBox(
                              width: 62.w,
                              child: CustomMaterialButton(
                                text: "أختر",
                                onPressed: () {
                                  cubit.animteToNextPage(1);
                                },
                                radius: 8.r,
                                width: 62.w,
                                height: 29.h,
                                color: MainColors.lightblue,
                                textColor: MainColors.blueTextColor,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: CustomElevatedButton(
                              elevatedButtonWidth: 149.w,
                              elevatedButtonheight: 40.h,
                              color: MainColors.blueTextColor,
                              textSize: 16,
                              radius: 16.r,
                              text: "أضافة سوال أخر",
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  8.ph,
                  const PublishButton(),
                  32.ph,
                ],
              )
            : const CircularProgressIndicator.adaptive().center();
      },
    );
  }
}

class QuestionAnswerDependingOnQuestionType extends StatelessWidget {
  final String qtype;
  final TextEditingController essayQuestionConrtoller;
  const QuestionAnswerDependingOnQuestionType({
    super.key,
    required this.qtype,
    required this.essayQuestionConrtoller,
  });

  @override
  Widget build(BuildContext context) {
    switch (qtype) {
      case "سؤال مقالي":
        return QuestionAreaItem(
          qText: "الاجابة",
          enabled: true,
          controller: essayQuestionConrtoller,
        );
      case "صح و خطأ":
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) => MultipleChoiceWidget(
            controller: TextEditingController(),
            symbol: answersSymbols[index],
            isSelected: index == 0,
          ),
          itemCount: 2,
        );
      case "إختيار من متعدد":
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) => MultipleChoiceWidget(
            controller: TextEditingController(),
            symbol: answersSymbols[index],
            isSelected: false,
          ),
          itemCount: 4,
        );
      default:
        return const Text("Error");
    }
  }
}
