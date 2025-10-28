import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetUserReportsUseCase
    extends BaseUseCase<GeneralReportsEntity, GetUserReportsParameters> {
  final BaseRepository baseRepository;

  GetUserReportsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralReportsEntity>> call({
    required GetUserReportsParameters parameter,
  }) async {
    return await baseRepository.getUserReports(
      userId: parameter.userId,
      currentPage: parameter.currentPage,
      perPage: parameter.perPage,
    );
  }
}

class GetUserReportsParameters extends PaginationParameters {
  final int userId;

  const GetUserReportsParameters({
    required this.userId,
    required super.currentPage,
    required super.perPage,
  });
}
