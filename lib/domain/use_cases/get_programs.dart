import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';

class GetProgramsUseCase extends BaseUsecase<GetProgramEntities, NoParameter> {
  BaseRepository baseRepository;
  GetProgramsUseCase({
    required this.baseRepository,
  });

  @override
  Future<Either<Failure, GetProgramEntities>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getPrograms();
  }
}
