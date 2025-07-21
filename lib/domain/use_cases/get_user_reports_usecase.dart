import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_user_reports_entities.dart';

class GetUserReportsUsecase
    extends BaseUsecase<GetUserReportsEntity, GetUserReportsParameters> {
  final BaseRepository baseRepository;

  GetUserReportsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetUserReportsEntity>> call(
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
