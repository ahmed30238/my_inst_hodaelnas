import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetSessionReportsUseCase
    extends BaseUseCase<GeneralReportsEntity, GetSessionReportsParameters> {
  final BaseRepository baseRepository;

  GetSessionReportsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralReportsEntity>> call({
    required GetSessionReportsParameters parameter,
  }) async {
    return await baseRepository.getSessionReports(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionReportsParameters extends PaginationParameters {
  final int sessionId;

  const GetSessionReportsParameters({
    required this.sessionId,
    required super.currentPage,
    required super.perPage,
  });
}
