import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';

class GetSessionsUsingProgramIdUsecase extends BaseUsecase<
    GetMySessionsEntities, GetSessionsUsingProgramIdParameters> {
  final BaseRepository baseRepository;

  GetSessionsUsingProgramIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetMySessionsEntities>> call(
      {required GetSessionsUsingProgramIdParameters parameter}) async {
    return baseRepository.getSessionsUsingProgramId(
        programId: parameter.programId);
  }
}

class GetSessionsUsingProgramIdParameters {
  final int programId;

  GetSessionsUsingProgramIdParameters({required this.programId});
}
