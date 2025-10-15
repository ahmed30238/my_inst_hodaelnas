import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';

class GetProgramUsersUsecase
    extends BaseUseCase<GetProgramUsersEntities, GetProgramUsersParameters> {
  final BaseRepository baseRepository;

  GetProgramUsersUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetProgramUsersEntities>> call(
      {required GetProgramUsersParameters parameter}) async {
    return await baseRepository.getProgramUsers(programId: parameter.programId);
  }
}

class GetProgramUsersParameters {
  final int programId;

  GetProgramUsersParameters({
    required this.programId,
  });
}
