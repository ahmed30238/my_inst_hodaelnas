import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_flashcard_by_id.dart';

class GetFlashCardByIdUseCase
    extends BaseUseCase<GetFlashCardByIdEntity, GetFlashCardByIdParameters> {
  BaseRepository baseRepository;

  GetFlashCardByIdUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetFlashCardByIdEntity>> call({
    required GetFlashCardByIdParameters parameter,
  }) async {
    return await baseRepository.getFlashCardById(
      flashCardId: parameter.flashCardId,
    );
  }
}

class GetFlashCardByIdParameters {
  final int flashCardId;

  GetFlashCardByIdParameters({required this.flashCardId});
}
