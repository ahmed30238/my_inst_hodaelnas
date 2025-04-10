import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_user_session_entities.dart';

class GetUserSessionsUsecase
    extends BaseUsecase<GetUserSessionEntities, GetUserSessionParameters> {
  final BaseRepository baseRepository;

  GetUserSessionsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetUserSessionEntities>> call(
      {required GetUserSessionParameters parameter}) async {
    return await baseRepository.getUserSessions(
      userId: parameter.userId,
      programId: parameter.programId,
    );
  }
}

class GetUserSessionParameters {
  final int userId;
  final int programId;

  GetUserSessionParameters({
    required this.userId,
    required this.programId,
  });
}
