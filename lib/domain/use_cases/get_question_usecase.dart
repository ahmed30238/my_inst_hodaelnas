// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_questions_entities.dart';

class GetQuestionUsecase
    extends BaseUseCase<GetQuestionsEntities, GetQuestionsParameters> {
  BaseRepository baseRepository;
  GetQuestionUsecase({
    required this.baseRepository,
  });
  @override
  Future<Either<Failure, GetQuestionsEntities>> call(
      {required GetQuestionsParameters parameter}) async {
    return await baseRepository.getQuestions(questionId: parameter.questionId);
  }
}

class GetQuestionsParameters {
  final int questionId;

  GetQuestionsParameters({required this.questionId});
}
