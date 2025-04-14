import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';

class GetUserQuizzesUsecase
    extends BaseUsecase<GetUserQuizzesEntities, GetUserQuizzesParameters> {
  final BaseRepository baseRepository;

  GetUserQuizzesUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetUserQuizzesEntities>> call(
      {required GetUserQuizzesParameters parameter}) async {
    return await baseRepository.getUserQuizzes(
      userId: parameter.userId,
      programId: parameter.programId,
    );
  }
}

class GetUserQuizzesParameters {
  final int userId;
  final int programId;
  GetUserQuizzesParameters({required this.userId, required this.programId});
}
