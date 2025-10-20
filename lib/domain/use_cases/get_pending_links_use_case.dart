import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_pending_links_entity.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetPendingLinksUseCase
    extends BaseUseCase<GetPendingLinksEntity, GetPendingLinksParameters> {
  final BaseRepository baseRepository;

  GetPendingLinksUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetPendingLinksEntity>> call({
    required GetPendingLinksParameters parameter,
  }) async {
    return await baseRepository.getPendingLinks(
      status: parameter.status,
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}

class GetPendingLinksParameters extends PaginationParameters {
  final String? status;

  const GetPendingLinksParameters({
    this.status,
    required super.currentPage,
    required super.perPage,
  });
}
