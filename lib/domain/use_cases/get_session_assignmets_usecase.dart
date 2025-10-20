import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/assignments_entity.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetSessionAssignmentsUseCase
    extends
        BaseUseCase<
          GeneralAssignmentsListEntity,
          GetSessionAssignmentsParameters
        > {
  final BaseRepository baseRepository;

  GetSessionAssignmentsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralAssignmentsListEntity>> call({
    required GetSessionAssignmentsParameters parameter,
  }) async {
    return await baseRepository.getSessionAssignments(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionAssignmentsParameters extends PaginationParameters {
  final int sessionId;

  const GetSessionAssignmentsParameters({
    required this.sessionId,
    required super.perPage,
    required super.currentPage,
  });
}
