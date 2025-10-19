import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';

class GetUserReportsUseCase
    extends BaseUseCase<GeneralReportsEntity, GetUserReportsParameters> {
  final BaseRepository baseRepository;

  GetUserReportsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralReportsEntity>> call(
      {required GetUserReportsParameters parameter}) async {
    return await baseRepository.getUserReports(userId: parameter.userId);
  }
}

class GetUserReportsParameters {
  final int userId;

  GetUserReportsParameters({
    required this.userId,
  });
}
