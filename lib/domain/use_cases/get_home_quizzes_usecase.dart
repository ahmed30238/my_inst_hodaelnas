import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';

class GetHomeQuizzesUsecase
    extends BaseUseCase<GetHomeQuizzesEntities, HomeQuizzesParameter> {
  final BaseRepository baseRepository;

  GetHomeQuizzesUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetHomeQuizzesEntities>> call(
      {required HomeQuizzesParameter parameter}) async {
    return await baseRepository.getHomeQuizzes(
      currentPage: parameter.currentPage,
      perPage: parameter.perPage,
    );
  }
}

class HomeQuizzesParameter {
  final int currentPage;
  final int perPage;

  HomeQuizzesParameter({
    required this.currentPage,
    required this.perPage,
  });
}
