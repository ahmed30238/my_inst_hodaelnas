// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_question_entities.dart';

class PostQuestionUsecase
    extends BaseUseCase<PostQuestionEntities, PostQuestionParameters> {
  BaseRepository baseRepository;
  PostQuestionUsecase({
    required this.baseRepository,
  });
  @override
  Future<Either<Failure, PostQuestionEntities>> call(
      {required PostQuestionParameters parameter}) async {
    return await baseRepository.postQuestions(data: parameter.data);
  }
}

class PostQuestionParameters {
  final QuestionDataToJson data;

  PostQuestionParameters({required this.data});
}
