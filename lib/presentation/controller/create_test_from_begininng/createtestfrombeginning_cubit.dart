import 'dart:developer';

import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:eazifly/domain/use_cases/post_question_usecase.dart';
import 'package:eazifly/domain/use_cases/update_question_usecase.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTestFromBeginningCubit extends Cubit<CreatetestfrombeginningState> {
  CreateTestFromBeginningCubit({
    required this.postQuestionUsecase,
    required this.updateQuestionUsecase,
  }) : super(CreatetestfrombeginningInitial());
  static CreateTestFromBeginningCubit get(context) => BlocProvider.of(context);

  List<String> chosenType = [];
  List<String> difficultyLevel = []; //very_easy,easy,medium,hard,very_hard
  TextEditingController questionController = TextEditingController();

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
  void postQuestion() async {
    log("$programId");
    log(difficultyRateIndex == 0 ? "easy" : "hard");
    emit(PostQuestionsLoadingState());
    var res = await postQuestionUsecase.call(
      parameter: PostQuestionParameters(
        data: PostQuestionToJsonData(
          arTitle: questionController.text, //! no place to write question
          enTitle: questionController.text, //! no place to wrie question
          level: difficultyRateIndex == 0 ? "easy" : "hard", // done
          mark: 8, //! no place to put mark
          programId: programId ?? 0, // done
          type: qTypeIndex == 0
              ? "text"
              : qTypeIndex == 1
                  ? "multiple_choice"
                  : "true_false", // done
          options: [
            QuestionOptions(
              optionStatus: "correct",
              arTitle: "صحيحة",
              enTitle: "correct",
            ),
            QuestionOptions(
              optionStatus: "incorrect",
              arTitle: "غير صحيحة",
              enTitle: "incorrect",
            ),
          ],
        ),
      ),
    );
    res.fold(
      (l) {
        emit(PostQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        postQuestionEntities = r;
        emit(PostQuestionsSuccessState());
      },
    );
  }

  UpdateQuestionEntities? updateQuestionEntities;
  UpdateQuestionUsecase? updateQuestionUsecase;
  void updateQuestion() async {
    emit(UpdateQuestionsLoadingState());
    var res = await updateQuestionUsecase?.call(
      parameter: UpdateQuestionParameters(
        data: PostQuestionToJsonData(
          arTitle: "العنوان عربي", //! no place to write question
          enTitle: "title english", //! no place to wrie question
          level: "easy", // done
          mark: 8, //! no place to put mark
          programId: 1, // done
          type: "multiple_choice", // done
          options: [
            QuestionOptions(
              optionStatus: "correct",
              arTitle: "صحيحة",
              enTitle: "correct",
            ),
            QuestionOptions(
              optionStatus: "incorrect",
              arTitle: "غير صحيحة",
              enTitle: "incorrect",
            ),
          ],
        ),
      ),
    );
    res?.fold(
      (l) {
        emit(UpdateQuestionsErrorState(errorMessage: l.message));
      },
      (r) {
        updateQuestionEntities = r;
        emit(UpdateQuestionsSuccessState());
      },
    );
  }
}
