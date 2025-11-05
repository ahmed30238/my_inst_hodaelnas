import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';

class PostQuizWithNewQuestionUsecase
    extends
        BaseUseCase<
          PostQuizWithNewQuestionEntities,
          PostQuizWithNewQuestionParameters
        > {
  final BaseRepository baseRepository;

  PostQuizWithNewQuestionUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, PostQuizWithNewQuestionEntities>> call({
    required PostQuizWithNewQuestionParameters parameter,
  }) async {
    return await baseRepository.postQuizWithNewQuestion(data: parameter.data);
  }
}

class PostQuizWithNewQuestionParameters {
  final PostQuizWithNewQuestionTojson data;

  PostQuizWithNewQuestionParameters({required this.data});
}
