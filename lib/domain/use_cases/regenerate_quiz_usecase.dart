import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';

class RegenerateQuizUsecase
    extends BaseUseCase<RegenerateQuizEntities, RegenerateQuizParamter> {
  BaseRepository baseRepository;
  RegenerateQuizUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, RegenerateQuizEntities>> call({
    required RegenerateQuizParamter parameter,
  }) async {
    return await baseRepository.regenerateQuiz(quizId: parameter.quizId);
  }
}

class RegenerateQuizParamter {
  final int quizId;

  RegenerateQuizParamter({required this.quizId});
}
