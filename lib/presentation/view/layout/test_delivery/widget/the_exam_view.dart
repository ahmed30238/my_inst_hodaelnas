import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/quiz_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ExamView extends StatefulWidget {
  final int quizId;
  const ExamView({super.key, required this.quizId});

  @override
  State<ExamView> createState() => _ExamViewState();
}

class _ExamViewState extends State<ExamView> {
  @override
  void initState() {
    TestsAndDeliveryCubit.get(context).getQuiz(quizId: widget.quizId,context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = TestsAndDeliveryCubit.get(context);
    var lang = context.loc!;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder(
          bloc: cubit,
          builder: (BuildContext context, state) => CustomAppBar(
            mainTitle: cubit.getQuizEntities?.data?.title ?? "no title",
            leadingText: lang.back,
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
        ),
      ),
      body: Column(
        children: [
          // 16.ph,
          // BlocBuilder(
          //   bloc: cubit,
          //   builder: (context, state) {
          //     var quizDetails = cubit.getQuizEntities?.data;
          //     return const TestContainerContentWidget(
          //       status: "",
          //       finishedStudentCount: qui,
          //       finishedStudentImages: [""],
          //       studentImages: [""],
          //       titleText: "تفاصيل الإختبار",
          //       studentCount: "0",
          //     );
          //   },
          // ),
          32.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                lang.questionsAndAnswers,
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
            ),
          ),
          8.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => cubit.quizLoader
                ? const QuizListShimmer()
                : Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        var quizItem =
                            cubit.getQuizEntities?.data?.questions?[index];
                        return quizItem?.type == "text"
                            ? EssayQuestionWidget(
                                level: quizItem?.level ?? "",
                                questionNumber: index + 1,
                                type: quizItem?.type ?? "",
                                controller: TextEditingController(
                                    text: quizItem?.title),
                              )
                            : quizItem?.type == "multiple_choice"
                                ? MultipleChoiseAreaWidget(
                                    isEditable: false,
                                    questionNumber: index + 1,
                                    enabled: false,
                                    type: quizItem?.type ?? "",
                                    level: quizItem?.level ?? '',
                                    controller: TextEditingController(
                                        text: quizItem?.title),
                                    choices: List.generate(
                                      quizItem?.options?.length ?? 0,
                                      (index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 6.h),
                                          child: MultipleChoiceWidget(
                                            enabled: false,
                                            isSelected: quizItem
                                                    ?.options?[index]
                                                    .optionStatus ==
                                                "correct",
                                            controller: TextEditingController(
                                                text: quizItem
                                                    ?.options?[index].title),
                                            symbol: answersSymbols[index],
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : TrueFalseQuestionAreaWidget(
                                    isEditable: false,
                                    index: index,
                                    level: quizItem?.level ?? "",
                                    type: quizItem?.type ?? "",
                                    controller: TextEditingController(
                                      text: quizItem?.title ?? "",
                                    ),
                                    choices: List.generate(
                                      2,
                                      (index) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 4.w,
                                          ),
                                          child: MultipleChoiceWidget(
                                            controller: TextEditingController(
                                              text: quizItem
                                                  ?.options?[index].title,
                                            ),
                                            enabled: false,
                                            symbol: answersSymbols[index],
                                            isSelected: quizItem
                                                    ?.options?[index]
                                                    .optionStatus ==
                                                "correct",
                                          ),
                                        );
                                      },
                                    ),
                                  );
                      },
                      itemCount:
                          cubit.getQuizEntities?.data?.questions?.length ?? 0,
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                    ),
                  ),
          ),
          8.ph,
          CustomElevatedButton(
            text: lang.show,
            color: MainColors.primary,
            width: 343.w,
            height: 48.h,
            radius: 16.r,
            onPressed: () {
              Navigator.pushNamed(
                context,
                RoutePaths.showUsersQuizAnswers,
                arguments: {
                  "quizTitle": cubit.getQuizEntities?.data?.title,
                  "quizId" :  cubit.getQuizEntities?.data?.id,
                },
              );
            },
          ),
          32.ph,
        ],
      ),
    );
  }
}
