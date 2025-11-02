import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/update_question_entities.dart';

class UpdateQuestionUsecase
    extends BaseUseCase<UpdateQuestionEntities, UpdateQuestionParameters> {
  BaseRepository baseRepository;
  UpdateQuestionUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, UpdateQuestionEntities>> call({
    required UpdateQuestionParameters parameter,
  }) async {
    return await baseRepository.updateQuestions(
      data: parameter.data,
      questionId: parameter.questionId ?? 0,
    );
  }
}

class UpdateQuestionParameters {
  final QuestionDataToJson data;
  final int? questionId;

  UpdateQuestionParameters({required this.data, this.questionId});
}
