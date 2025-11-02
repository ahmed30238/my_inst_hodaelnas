import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../entities/general_entities/taps_entities/session_list_entities.dart';

class GetSessionsUsingProgramIdUsecase
    extends
        BaseUseCase<
          GeneralSessionsListEntity,
          GetSessionsUsingProgramIdParameters
        > {
  final BaseRepository baseRepository;

  GetSessionsUsingProgramIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralSessionsListEntity>> call({
    required GetSessionsUsingProgramIdParameters parameter,
  }) async {
    return baseRepository.getSessionsUsingProgramId(
      programId: parameter.programId,
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}

class GetSessionsUsingProgramIdParameters {
  final int programId;
  final int perPage;
  final int currentPage;

  GetSessionsUsingProgramIdParameters({
    required this.perPage,
    required this.currentPage,
    required this.programId,
  });
}
