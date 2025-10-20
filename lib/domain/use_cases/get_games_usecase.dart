import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:equatable/equatable.dart';

class GetGamesUseCase extends BaseUseCase<GetGamesEntity, GetGamesParameters> {
  final BaseRepository baseRepository;

  GetGamesUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetGamesEntity>> call({
    required GetGamesParameters parameter,
  }) async {
    return await baseRepository.getGames(
      programId: parameter.programId,
      currentPage: parameter.currentPage,
      perPage: parameter.perPage,
    );
  }
}

class GetGamesParameters extends PaginationParameters {
  final int programId;

  const GetGamesParameters({
    required this.programId,
    required super.currentPage,
    required super.perPage,
  });
}

class PaginationParameters extends Equatable {
  final int currentPage;
  final int perPage;

  const PaginationParameters({
    required this.currentPage,
    required this.perPage,
  });

  @override
  List<Object?> get props => [currentPage, perPage];
}
