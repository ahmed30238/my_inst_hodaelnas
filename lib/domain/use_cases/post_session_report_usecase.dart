import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/sessions/reports/post_report_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';

class PosSessionReportUsecase
    extends BaseUseCase<PostSessionReportEntity, PostSessionReportParameters> {
  final BaseRepository baseRepository;

  PosSessionReportUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, PostSessionReportEntity>> call({
    required PostSessionReportParameters parameter,
  }) async {
    return await baseRepository.postSessionReport(data: parameter.data);
  }
}

class PostSessionReportParameters {
  final ReportDataToJson data;

  PostSessionReportParameters({required this.data});
}
