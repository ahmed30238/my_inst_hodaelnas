import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';

class GetUserSessionsUsecase
    extends BaseUsecase<GetMySessionsEntity, GetUserSessionParameters> {
  final BaseRepository baseRepository;

  GetUserSessionsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetMySessionsEntity>> call(
      {required GetUserSessionParameters parameter}) async {
    return await baseRepository.getUserSessions(
      userId: parameter.userId,
      programId: parameter.programId,
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}

class GetUserSessionParameters {
  final int userId;
  final int programId;
  final int perPage;
  final int currentPage;
  GetUserSessionParameters({
    required this.userId,
    required this.programId,
    required this.perPage,
    required this.currentPage,
  });
}
