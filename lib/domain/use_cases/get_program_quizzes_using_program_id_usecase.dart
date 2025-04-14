import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_program_quizzes_using_program_id_entities.dart';

class GetProgramQuizzesUsingProgramIdUsecase extends BaseUsecase<
    GetProgramQuizzesUsingProgramIdEntities,
    GetProgramQuizzesUsingProgramIdParameters> {
  final BaseRepository baseRepository;

  GetProgramQuizzesUsingProgramIdUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetProgramQuizzesUsingProgramIdEntities>> call(
      {required GetProgramQuizzesUsingProgramIdParameters parameter}) async {
    return await baseRepository.getQuizzesUsingProgramId(
        programId: parameter.programId);
  }
}

class GetProgramQuizzesUsingProgramIdParameters {
  final int programId;
  GetProgramQuizzesUsingProgramIdParameters({required this.programId});
}
