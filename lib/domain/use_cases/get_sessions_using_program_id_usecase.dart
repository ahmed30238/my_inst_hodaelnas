import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_sessions_using_program_id_entities.dart';

class GetSessionsUsingProgramIdUsecase extends BaseUsecase<
    GetSessionsUsingProgramIdEntities, GetSessionsUsingProgramIdParameters> {
  final BaseRepository baseRepository;

  GetSessionsUsingProgramIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetSessionsUsingProgramIdEntities>> call(
      {required GetSessionsUsingProgramIdParameters parameter}) async {
    return baseRepository.getSessionsUsingProgramId(
        programId: parameter.programId);
  }
}

class GetSessionsUsingProgramIdParameters {
  final int programId;

  GetSessionsUsingProgramIdParameters({required this.programId});
}
