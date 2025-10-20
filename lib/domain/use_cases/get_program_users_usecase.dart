import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetProgramUsersUseCase
    extends BaseUseCase<GetProgramUsersEntities, GetProgramUsersParameters> {
  final BaseRepository baseRepository;

  GetProgramUsersUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetProgramUsersEntities>> call({
    required GetProgramUsersParameters parameter,
  }) async {
    return await baseRepository.getProgramUsers(
      programId: parameter.programId,
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
      phone: parameter.phone,
      name: parameter.name,
    );
  }
}

class GetProgramUsersParameters extends PaginationParameters {
  final int programId;
  final String? phone;
  final String? name;

  const GetProgramUsersParameters({
    required this.programId,
    required super.currentPage,
    required super.perPage,
    this.name,
    this.phone,
  });
}
