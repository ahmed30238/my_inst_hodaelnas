import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_quiz_users_answers_entities.dart';

class GetQuizUsersAnswerUsecase
    extends
        BaseUseCase<GetQuizUsersAnswersEntity, GetQuizUsersAnswerParameters> {
  final BaseRepository baseRepository;

  GetQuizUsersAnswerUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetQuizUsersAnswersEntity>> call({
    required GetQuizUsersAnswerParameters parameter,
  }) async {
    return await baseRepository.getQuizUsersAnswer(quizId: parameter.quizId);
  }
}

class GetQuizUsersAnswerParameters {
  final int quizId;

  GetQuizUsersAnswerParameters({required this.quizId});
}
