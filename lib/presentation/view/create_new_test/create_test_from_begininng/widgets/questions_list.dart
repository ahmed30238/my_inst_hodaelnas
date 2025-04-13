import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/chosen_questions_screen/wdgets/chosen_qustion_and_answer_container.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/program_titled_dropdown.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/publish_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionsListItem extends StatelessWidget {
  const QuestionsListItem({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return BlocBuilder<ProgramsCubit, ProgramsState>(
      builder: (context, state) {
        var programs = ProgramsCubit.get(context).getProgramEntities?.data;
        return Column(
          children: [
            Expanded(
              child: Form(
                key: cubit.programFormKey,
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  children: [
                    40.ph,
                    BlocBuilder<CreateTestFromBeginningCubit,
                        CreatetestfrombeginningState>(
                      builder: (context, state) {
                        return programs != null
                            ? ProgramDropDownWidget(
                              
                                programs: programs,
                                cubit: cubit,
                              )
                            : const CircularProgressIndicator.adaptive()
                                .center();
                      },
                    ),
                    32.ph,
                    //! added question
                    BlocBuilder(
                      bloc: cubit,
                      builder: (context, state) => ListView.separated(
                        addRepaintBoundaries: true,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          if (index >= cubit.isInitialized.length ||
                              !cubit.isInitialized[index]) {
                            cubit.questionController
                                .add(TextEditingController());
                            cubit.essayQuestionController
                                .add(TextEditingController());
                            cubit.isInitialized
                                .add(true); // Mark as initialized
                          }
                          return ChosenQusetionAndAnswerContainer(
                            // validator: (value) {
                            //   if (value!.isEmpty) {
                            //     return "required";
                            //   }
                            //   return null;
                            // },
                            essayQuestionController:
                                cubit.essayQuestionController[index],
                            controller: cubit.questionController[index],
                            difficultyLevel: cubit.difficultyLevel[index],
                            qType: cubit.chosenType[index],
                          );
                        },
                        separatorBuilder: (context, index) => 32.ph,
                        itemCount: cubit.difficultyLevel.length,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 62.w,
                        child: CustomMaterialButton(
                          text: "أختر",
                          onPressed: () {
                            if (cubit.programFormKey.currentState!.validate()) {
                              cubit.animteToNextPage(1);
                            }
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
        );
      },
    );
  }
}
