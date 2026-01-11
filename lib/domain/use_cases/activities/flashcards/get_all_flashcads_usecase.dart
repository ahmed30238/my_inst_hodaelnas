import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_all_flashcards_entity.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';

class GetAllFlashCardsUseCase
    extends BaseUseCase<GetAllFlashCardsEntity, PaginationParameters> {
  BaseRepository baseRepository;

  GetAllFlashCardsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetAllFlashCardsEntity>> call({
    required PaginationParameters parameter,
  }) async {
    return await baseRepository.getAllFlashCard(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
    );
  }
}
