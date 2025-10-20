import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

import '../entities/general_entities/taps_entities/session_list_entities.dart';

class GetUserSessionsUseCase
    extends BaseUseCase<GeneralSessionsListEntity, GetUserSessionParameters> {
  final BaseRepository baseRepository;

  GetUserSessionsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralSessionsListEntity>> call({
    required GetUserSessionParameters parameter,
  }) async {
    return await baseRepository.getUserSessions(
      userId: parameter.userId,
      programId: parameter.programId,
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}

class GetUserSessionParameters extends PaginationParameters {
  final int userId;
  final int programId;

  const GetUserSessionParameters({
    required this.userId,
    required this.programId,
    required super.perPage,
    required super.currentPage,
  });
}
