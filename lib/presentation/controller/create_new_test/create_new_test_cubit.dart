import 'dart:developer';

import 'package:eazifly/core/component/custom_dialog.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/search_system/searchable_interface.dart';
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

import '../../../core/enums/search_by_enum.dart';

class CreateNewTestCubit extends Cubit<CreateNewTestState>
    implements Searchable {
  CreateNewTestCubit({
    required this.postQuizUseCase,
    required this.getProgramUsersUseCase,
    required this.assignUsersToQuizUseCase,
    required this.regenerateQuizUseCase,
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
  TextEditingController programTitleController = TextEditingController();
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

  // final TextEditingController searchController = TextEditingController();
  //
  // String studentSearchType = 'name';
  //
  // void changeStudentSearchType(String type) {
  //   studentSearchType = type;
  //   emit(ChangeStudentSearchType());
  // }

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
    CreateTestFromQuestionBankBody(),
    const FirstScreen(),
    PublishTest(),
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

  int programId = 0;

  void updateProgramId(int value) {
    programId = value;
    log("$programId");
  }

  String? programTitle;

  String updateProgramTitle(String title) {
    programTitleController.text = title;
    return programTitle = title;
  }

  GetProgramUsersEntities? getProgramUsersEntities;
  GetProgramUsersUseCase getProgramUsersUseCase;
  bool getProgramUsersLoader = false;
  static const perStudentsProgramPage = 10;
  int currentProgramStudentsPage = 1;
  bool hasMoreProgramStudents = false;
  bool isLoadingMoreProgramStudents = false;

  Future<void> getProgramUsers({
    bool isLoadMore = false,
    String? name,
    String? phone,
  }) async {
    if (!isLoadMore) {
      currentProgramStudentsPage = 1;
      getProgramUsersLoader = true;
      hasMoreProgramStudents = true;
      getProgramUsersEntities = null;
      emit(GetProgramUsersLoadingState());
    } else {
      if (isLoadingMoreProgramStudents || !hasMoreProgramStudents) return;
      isLoadingMoreProgramStudents = true;
      emit(GetProgramUsersLoadingMoreState());
    }
    final res = await getProgramUsersUseCase.call(
      parameter: GetProgramUsersParameters(
        programId: programId,
        currentPage: currentProgramStudentsPage,
        perPage: perStudentsProgramPage,
        phone: phone,
        name: name,
      ),
    );
    res.fold(
      (l) {
        isLoadingMoreProgramStudents = false;
        if (isLoadMore) {
          emit(GetProgramUsersLoadingMoreErrorState(errorMessage: l.message));
        } else {
          getProgramUsersLoader = false;
          emit(GetProgramUsersErrorState(errorMessage: l.message));
        }
      },
      (r) {
        isLoadingMoreProgramStudents = false;
        if (isLoadMore && getProgramUsersEntities != null) {
          if (r.data != null) {
            getProgramUsersEntities?.data?.addAll(r.data!);
          }
          if (r.meta != null) {
            getProgramUsersEntities!.meta = r.meta;
          }
        } else {
          getProgramUsersEntities = r;
        }
        if (r.meta != null) {
          hasMoreProgramStudents =
              currentProgramStudentsPage < (r.meta!.lastPage ?? 1);
        } else {
          hasMoreProgramStudents =
              (r.data?.length ?? 0) >= perStudentsProgramPage;
        }

        currentProgramStudentsPage++;

        log("students Length: ${getProgramUsersEntities?.data?.length}");

        getProgramUsersLoader = false;
        emit(GetProgramUsersSuccessState());
      },
    );
  }

  void initStudentsScrollController() {
    log("listener");
    _studentScrollController.addListener(() {
      if (_studentScrollController.position.pixels >=
          _studentScrollController.position.maxScrollExtent) {
        loadMoreUsers();
      }
    });
  }

  final ScrollController _studentScrollController = ScrollController();

  ScrollController get studentScrollController => _studentScrollController;

  void loadMoreUsers() {
    log("loading");
    if (hasMoreProgramStudents && !isLoadingMoreProgramStudents) {
      getProgramUsers(isLoadMore: true);
    }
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
  AssignUsersToQuizUsecase assignUsersToQuizUseCase;
  bool assignUsersToQuizLoader = false;

  Future<void> assignUsersToQuiz({
    required BuildContext context,
    required int quizId,
  }) async {
    assignUsersToQuizLoader = true;
    emit(GetProgramUsersLoadingState());
    final res = await assignUsersToQuizUseCase.call(
      parameter: AssignUsersToQuizParameters(
        data: AssignUsersToQuizToJson(
          programId: programId,
          quizId: quizId,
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
              arguments: programId,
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
  PostQuizUsecase postQuizUseCase;
  bool postQuizLoader = false;

  Future<void> postQuiz({
    required BuildContext context,
    required int programId,
  }) async {
    if (questionsSpecificationsForm.currentState!.validate()) {
      postQuizLoader = true;
      emit(PostQuizLoadingState());
      PostQuizDataToJson data = PostQuizDataToJson(
        deadline: deadLineController.text,
        level: QuestionDifficulityEnum.values[hardAverageIndex].requestValue,
        title: quizTitleController.text,
        numberOfQuestions: int.parse(numberOfQuestionController.text),
        programId: programId,
      );
      var res = await postQuizUseCase.call(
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
  RegenerateQuizUsecase regenerateQuizUseCase;
  bool regenerateQuizLoader = false;

  Future<void> regenerateQuiz() async {
    regenerateQuizLoader = true;
    emit(RegenerateQuizLoadingState());
    var res = await regenerateQuizUseCase.call(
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
    programTitleController.clear();
    quizFinalDegreeController.clear();
    deadLineController.clear();
  }

  //! ################ close cubit ###################

  @override
  Future<void> close() {
    _studentScrollController.dispose();
    numberOfQuestionController.dispose();
    programTitleController.dispose();
    quizFinalDegreeController.dispose();
    deadLineController.dispose();
    return super.close();
  }

  @override
  String currentSearchType = SearchByEnum.name.requestValue;

  @override
  final searchController = TextEditingController();

  String get studentSearchType => currentSearchType;

  @override
  void changeSearchType(String type) {
    currentSearchType = type;
    emit(SearchTypeChanged(type: type));
  }

  @override
  void executeSearch(BuildContext context) {
    getProgramUsers();
  }

  @override
  bool canSearch() {
    return searchController.text.length >= 3;
  }
}
