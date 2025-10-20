// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

import '../entities/general_entities/taps_entities/session_list_entities.dart';

class GetMySessionsUseCase
    extends BaseUseCase<GeneralSessionsListEntity, GetMySessionsParameters> {
  BaseRepository baseRepository;

  GetMySessionsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GeneralSessionsListEntity>> call({
    required GetMySessionsParameters parameter,
  }) async {
    return await baseRepository.getMySession(
      date: parameter.date,
      currentPage: parameter.currentPage,
      perPage: parameter.perPage,
    );
  }
}

class GetMySessionsParameters extends PaginationParameters {
  final String? date;

  const GetMySessionsParameters({
    this.date,
    required super.perPage,
    required super.currentPage,
  });
}
