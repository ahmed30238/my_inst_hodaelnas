import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_session_reports_entities.dart';

class GetSessionReportsUsecase
    extends BaseUsecase<GetSessionReportsEntity, GetSessionReportsParameters> {
  final BaseRepository baseRepository;

  GetSessionReportsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetSessionReportsEntity>> call(
      {required GetSessionReportsParameters parameter}) async {
    return await baseRepository.getSessionReports(
        sessionId: parameter.sessionId);
  }
}

class GetSessionReportsParameters {
  final int sessionId;

  GetSessionReportsParameters({required this.sessionId});
}
