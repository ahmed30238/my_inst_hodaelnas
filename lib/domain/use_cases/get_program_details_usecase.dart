import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_program_details_entities.dart';

class GetProgramDetailsUsecase extends BaseUsecase<GetProgramDetailsEntities,
    GetProgramDetailsParameters> {
  final BaseRepository baseRepository;

  GetProgramDetailsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetProgramDetailsEntities>> call(
      {required GetProgramDetailsParameters parameter}) async {
    return baseRepository.getProgramDetails(programId: parameter.programId);
  }
}

class GetProgramDetailsParameters {
  final int programId;

  GetProgramDetailsParameters({required this.programId});
}
