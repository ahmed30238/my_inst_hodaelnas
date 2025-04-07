import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  CreateTestFromBeginningCubit({
    required this.postQuestionUsecase,
    required this.updateQuestionUsecase,
  }) : super(CreatetestfrombeginningInitial());
  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);
  GlobalKey<FormState> programFormKey = GlobalKey<FormState>();
  PageController pageController = PageController(
    initialPage: 0,
    keepPage: true,
  );
  int pageIndex = 0;
  void pageChanged(int index) {
    pageIndex = index;
  }

  List<CustomAppBar> appBars(BuildContext context) {
    emit(ChangeAppBarState());
    return [
      CustomAppBar(
        mainTitle: "إنشاء إختبار من البداية",
        leadingText: "عودة",
        leadingIcon: Icons.arrow_back_ios,
        onLeadinTap: () => Navigator.pop(context),
      ),
      CustomAppBar(
        mainTitle: "السؤال الأول",
        leadingText: "إنشاء إختبار",
        leadingCustomWidth: 105.w,
        isCenterTitle: true,
        onLeadinTap: () {
          pageController.animateToPage(
            0,
            duration: const Duration(microseconds: 500),
            curve: Curves.bounceInOut,
          );
        },
      )
    ];
  }

  animteToNextPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(microseconds: 300),
      curve: Curves.bounceIn,
    );
    emit(ChangePageIndexState());
  }

  List<String> chosenType = [];
  List<String> difficultyLevel = []; //very_easy,easy,medium,hard,very_hard
  TextEditingController questionController = TextEditingController();
  List<TextEditingController> essayQuestionController = [];

  int qTypeIndex = 0;
  void changeQTypeIndex(int index) {
    qTypeIndex = index;
    emit(ChangeIndexState());
  }

  int difficultyRateIndex = 0;
  void changeDifficultyRateIndex(int index) {
    difficultyRateIndex = index;
    emit(ChangeDifficultyRateIndexState());
  }

  int? programId;
  int programIdMethod(int id) {
    programId = id;
    return programId ?? 0;
  }

  PostQuestionUsecase postQuestionUsecase;
  PostQuestionEntities? postQuestionEntities;
  bool postQuestionLoader = false;
  List<String> qDifficultyLevelEn = [
    "very_easy",
    "easy",
    "medium",
    "hard",
    "very_hard",
  ];
  List<String> qTypeListEn = [
    "text",
    "multiple_choice",
    "true_false",
  ];
  //! ##################### API ########################
  void postQuestion() async {
    postQuestionLoader = true;
    log("$programId");
    log(qDifficultyLevelEn[difficultyRateIndex]);
    emit(PostQuestionsLoadingState());
    final questionData = QuestionDataToJson(questions: [
      Question(
        type: "multiple_choice",
        level: "very_easy",
        mark: 10,
        programId: 1,
        ar: QuestionContent(title: "ما هو "),
        en: QuestionContent(title: "question?"),
        options: [
          QuestionOption(
            optionStatus: "correct",
            ar: QuestionContent(title: "الاجابة الصحيحة"),
            en: QuestionContent(title: "correct answer"),
          ),
          QuestionOption(
            optionStatus: "incorrect",
            ar: QuestionContent(title: "الاجابة الخاطئة"),
            en: QuestionContent(title: "incorrect answer"),
          ),
          QuestionOption(
            optionStatus: "incorrect",
            ar: QuestionContent(title: "الاجابة الخاطئة2"),
            en: QuestionContent(title: "incorrect answer2"),
          ),
        ],
      ),
    ]);
    var res = await postQuestionUsecase.call(
      parameter: PostQuestionParameters(
        data: questionData,
      ),
    );
    res.fold(
      (l) {
        emit(PostQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postQuestionEntities = r;
        postQuestionLoader = false;
        emit(PostQuestionsSuccessState());
      },
    );
  }

  UpdateQuestionEntities? updateQuestionEntities;
  UpdateQuestionUsecase? updateQuestionUsecase;
  // void updateQuestion() async {
  //   emit(UpdateQuestionsLoadingState());
  //   var res = await updateQuestionUsecase?.call(
  //     parameter: UpdateQuestionParameters(
  //       data: PostQuestionToJsonData(
  //         arTitle: "العنوان عربي", //! no place to write question
  //         enTitle: "title english", //! no place to wrie question
  //         level: "easy", // done
  //         mark: 8, //! no place to put mark
  //         programId: 1, // done
  //         type: "multiple_choice", // done
  //         options: [
  //           QuestionOptions(
  //             optionStatus: "correct",
  //             arTitle: "صحيحة",
  //             enTitle: "correct",
  //           ),
  //           QuestionOptions(
  //             optionStatus: "incorrect",
  //             arTitle: "غير صحيحة",
  //             enTitle: "incorrect",
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  //   res?.fold(
  //     (l) {
  //       emit(UpdateQuestionsErrorState(errorMessage: l.message));
  //     },
  //     (r) {
  //       updateQuestionEntities = r;
  //       emit(UpdateQuestionsSuccessState());
  //     },
  //   );
  // }

  @override
  Future<void> close() {
    pageController.dispose();
    questionController.dispose();
    essayQuestionController.map((e) => e.dispose());
    return super.close();
  }
}
