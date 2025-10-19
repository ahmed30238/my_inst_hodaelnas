import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../entities/general_entities/taps_entities/quiz_entities.dart';

class GetProgramQuizzesUsingProgramIdUsecase
    extends
        BaseUseCase<
          GeneralQuizzesListEntity,
          GetProgramQuizzesUsingProgramIdParameters
        > {
  final BaseRepository baseRepository;

  GetProgramQuizzesUsingProgramIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralQuizzesListEntity>> call({
    required GetProgramQuizzesUsingProgramIdParameters parameter,
  }) async {
    return await baseRepository.getQuizzesUsingProgramId(
      programId: parameter.programId,
    );
  }
}

class GetProgramQuizzesUsingProgramIdParameters {
  final int programId;
  final int currentPage;
  final int perPage;

  GetProgramQuizzesUsingProgramIdParameters({
    required this.programId,
    required this.perPage,
    required this.currentPage,
  });
}
