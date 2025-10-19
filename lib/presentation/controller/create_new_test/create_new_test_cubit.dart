import 'dart:developer';

import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/quiz/assign_user_to_quiz_model.dart';
import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:eazifly/domain/entities/assign_users_to_quiz_entities.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:eazifly/domain/use_cases/assign_users_to_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/get_program_users_usecase.dart';
import 'package:eazifly/domain/use_cases/post_quiz_usecase.dart';
import 'package:eazifly/domain/use_cases/regenerate_quiz_usecase.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_state.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/publish_test/publish_test_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/first_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/quiz_specification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateNewTestCubit extends Cubit<CreateNewTestState> {
  CreateNewTestCubit({
    required this.postQuizUsecase,
    required this.getProgramUsersUsecase,
    required this.assignUsersToQuizUsecase,
    required this.regenerateQuizUsecase,
  }) : super(CreateNewTestInitial());

  static CreateNewTestCubit get(context) => BlocProvider.of(context);
  int stepperIndex = 1;

  void changeStepperIndex(int index) {
    stepperIndex = index;
    emit(ChangeStepperInexState());
  }

  GlobalKey<FormState> questionsSpecificationsForm = GlobalKey<FormState>();
  TextEditingController numberOfQuestionController = TextEditingController();
  TextEditingController quizFinalDegreeController = TextEditingController();
  TextEditingController deadLineController = TextEditingController();
  TextEditingController programTitleConrtoller = TextEditingController();
  TextEditingController quizTitleController = TextEditingController();

  int hardAverageIndex = 0;

  void changeHardAverageIndex(int index) {
    hardAverageIndex = index;
    emit(ChangeHardAverageInexState());
  }

  void incrementStepperIndex() {
    stepperIndex++;
    emit(IncrementStepperInexState());
  }

  void decrementStepperIndex() {
    stepperIndex--;
    emit(DecrementStepperInexState());
  }

  // int solIndex = 0;

  // void changeIndex(int index) {
  //   solIndex = index;
  //   emit(ChangeIndexState());
  // }

  // int trueFalseIndex = 0;

  // void changeTrueFalseIndex(int index) {
  //   trueFalseIndex = index;
  //   emit(ChangeTrueFalseIndexState());
  // }

  List<Widget> screens = [
    const SizedBox(),
    const CreateTestFromQuestionBankBody(),
    const FirstScreen(),
    const PublishTest(),
  ];
  List<String> trueFalseQ = ["صح", "خطأ"];

  List<bool> checked = [];
  bool isAllChecked = false;

  void changeAllCheckedValue() {
    isAllChecked = !isAllChecked;
    emit(ChangeIsAllCheckedState());
  }

  changeCheckBoxVal(int btnNum) {
    checked[btnNum] = !checked[btnNum];
    emit(CheckBoxValState());
  }

  //! ###################### API #######################

  int? programId;
  String? programTitle;

  String updateProgramTitle(String title) {
    programTitleConrtoller.text = title;
    return programTitle = title;
  }

  GetProgramUsersEntities? getProgramUsersEntities;
  GetProgramUsersUsecase getProgramUsersUsecase;
  bool getProgramUsersLoader = false;

  void getProgramUsers() async {
    getProgramUsersLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await getProgramUsersUsecase.call(
      parameter: GetProgramUsersParameters(programId: programId ?? -1),
    );
    res.fold(
      (l) {
        getProgramUsersLoader = false;
        emit(GetProgramUsersErrorState(errorMessage: l.message));
      },
      (r) {
        getProgramUsersLoader = false;
        getProgramUsersEntities = r;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  List<int> selectedUsersIds = [];

  void selectUser(int userId) {
    if (selectedUsersIds.contains(userId)) {
      log("removed user id => $userId");
      selectedUsersIds.remove(userId);
    } else {
      log("added user id => $userId");
      selectedUsersIds.add(userId);
    }
    log("$selectedUsersIds");
    emit(SelectedUsersIdsState());
  }

  AssignUsersToQuizEntities? assignUsersToQuizEntities;
  AssignUsersToQuizUsecase assignUsersToQuizUsecase;
  bool assignUsersToQuizLoader = false;

  void assignUsersToQuiz(BuildContext context) async {
    assignUsersToQuizLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await assignUsersToQuizUsecase.call(
      parameter: AssignUsersToQuizParameters(
        data: AssignUsersToQuizToJson(
          programId: programId ?? -1,
          quizId: postQuizEntities?.id ?? -1,
          userIds: selectedUsersIds,
        ),
      ),
    );
    res.fold(
      (l) {
        assignUsersToQuizLoader = false;
        emit(GetProgramUsersErrorState(errorMessage: l.message));
      },
      (r) {
        assignUsersToQuizLoader = false;
        showAdaptiveDialog(
          context: context,
          builder: (context) => const CustomDialog(
            title: "جاري مراجعة الأسئلة قبل النشر",
            subTitle:
                "يُرجى الانتظار حتى يتم التحقق من صحة جميع الأسئلة قبل نشر الاختبار.",
            loader: true,
          ),
          barrierDismissible: true,
        );
        Future.delayed(const Duration(milliseconds: 500), () {
          if (context.mounted) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RoutePaths.layoutPath,
              (route) => false,
            );
          }
        });
        assignUsersToQuizEntities = r;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  //! ################# postQuiz ################
  PostQuizDataEntities? postQuizEntities;
  PostQuizUsecase postQuizUsecase;
  bool postQuizLoader = false;

  Future<void> postQuiz(BuildContext context) async {
    if (questionsSpecificationsForm.currentState!.validate()) {
      postQuizLoader = true;
      emit(PostQuizLoadingState());
      PostQuizDataToJson data = PostQuizDataToJson(
        deadline: deadLineController.text,
        level: QuestionDifficulityEnum.values[hardAverageIndex].requestValue,
        title: quizTitleController.text,
        numberOfQuestions: int.parse(numberOfQuestionController.text),
        programId: programId ?? -1,
        // questions: [1, 2],
      );
      var res = await postQuizUsecase.call(
        parameter: PostQuizParameters(data: data),
      );
      res.fold(
        (l) {
          postQuizLoader = false;
          log("Error Message => ${l.message}");
          showAdaptiveDialog(
            context: context,
            builder: (context) => CustomDialog(
              title: l.message,
              subTitle: "هل تريد انشاء اختبار بشكل يدوي؟",
              button: CustomElevatedButton(
                color: MainColors.primary,
                width: 200.w,
                radius: 16.r,
                text: "انشاء اختبار من البداية",
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RoutePaths.createTestFromBegininng,
                  );
                },
              ),
            ),
          );

          emit(PostQuizErrorState(errorMessage: l.message));
        },
        (r) {
          log("su");
          postQuizEntities = r;
          log("filled ${postQuizEntities?.numberOfQuestions}");
          postQuizLoader = false;
          clearControllers();
          emit(PostQuizSuccessState());
          Future.delayed(
            const Duration(microseconds: 200),
            () => incrementStepperIndex(),
          );
        },
      );
    }
  }

  //! ##################### regenerate Quiz #########################
  RegenerateQuizEntities? regenerateQuizEntities;
  RegenerateQuizUsecase regenerateQuizUsecase;
  bool regenerateQuizLoader = false;

  Future<void> regenerateQuiz() async {
    regenerateQuizLoader = true;
    emit(RegenerateQuizLoadingState());
    var res = await regenerateQuizUsecase.call(
      parameter: RegenerateQuizParamter(quizId: postQuizEntities?.id ?? -1),
    );
    res.fold(
      (l) {
        regenerateQuizLoader = false;
        emit(RegenerateQuizErrorState(errorMessage: l.message));
      },
      (r) {
        regenerateQuizEntities = r;
        regenerateQuizLoader = false;
        emit(RegenerateQuizSuccessState());
      },
    );
  }

  void clearControllers() {
    numberOfQuestionController.clear();
    programTitleConrtoller.clear();
    quizFinalDegreeController.clear();
    deadLineController.clear();
  }

  //! ################ close cubit ###################

  @override
  Future<void> close() {
    numberOfQuestionController.dispose();
    programTitleConrtoller.dispose();
    quizFinalDegreeController.dispose();
    deadLineController.dispose();
    return super.close();
  }
}
