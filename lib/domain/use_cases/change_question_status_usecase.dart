import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/change_question_status_entities.dart';

class ChangeQuestionStatusUsecase
    extends
        BaseUseCase<
          ChangeQuestionStatusEntities,
          ChangeQuestionStatusParameters
        > {
  BaseRepository baseRepository;
  ChangeQuestionStatusUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, ChangeQuestionStatusEntities>> call({
    required ChangeQuestionStatusParameters parameter,
  }) async {
    return await baseRepository.changeQuestionsStatus(
      questionId: parameter.questionId,
      status: parameter.status,
    );
  }
}

class ChangeQuestionStatusParameters {
  final String status;
  final int questionId;

  ChangeQuestionStatusParameters({
    required this.status,
    required this.questionId,
  });
}
