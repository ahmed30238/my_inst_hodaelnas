import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';

class GetProgramsUseCase extends BaseUsecase<GetProgramEntities, GetProgramsParameters> {
  BaseRepository baseRepository;
  GetProgramsUseCase({
    required this.baseRepository,
  });

  @override
  Future<Either<Failure, GetProgramEntities>> call(
      {required GetProgramsParameters parameter}) async {
    return await baseRepository.getPrograms(
      isFilter: parameter.isFilter,
      title: parameter.title,
    );
  }
}
class GetProgramsParameters {
  final String? title;
  final bool isFilter;
  GetProgramsParameters({
     this.title,
    required this.isFilter,
  });
  
}