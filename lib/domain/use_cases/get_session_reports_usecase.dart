import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../entities/get_user_reports_entities.dart';

class GetSessionReportsUseCase
    extends BaseUseCase<GetReportsTapsEntity, GetSessionReportsParameters> {
  final BaseRepository baseRepository;

  GetSessionReportsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetReportsTapsEntity>> call({
    required GetSessionReportsParameters parameter,
  }) async {
    return await baseRepository.getSessionReports(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionReportsParameters {
  final int sessionId;
  final int perPage;
  final int currentPage;

  GetSessionReportsParameters({
    required this.sessionId,
    required this.currentPage,
    required this.perPage,
  });
}
