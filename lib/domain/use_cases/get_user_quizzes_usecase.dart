import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../entities/general_entities/taps_entities/quiz_entities.dart';

class GetUserQuizzesUseCase
    extends BaseUseCase<GeneralQuizzesListEntity, GetUserQuizzesParameters> {
  final BaseRepository baseRepository;

  GetUserQuizzesUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralQuizzesListEntity>> call({
    required GetUserQuizzesParameters parameter,
  }) async {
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
