import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_quiz_entities.dart';

class GetQuizUsecase extends BaseUseCase<GetQuizEntities, GetQuizParameters> {
  final BaseRepository baseRepository;

  GetQuizUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetQuizEntities>> call({
    required GetQuizParameters parameter,
  }) async {
    return await baseRepository.getQuiz(quizId: parameter.quizId);
  }
}

class GetQuizParameters {
  final int quizId;

  GetQuizParameters({required this.quizId});
}
