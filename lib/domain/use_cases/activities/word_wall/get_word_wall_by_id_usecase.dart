import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_word_wall_by_id_entiy.dart';

class GetWordWallByIdUseCase
    extends BaseUseCase<GetWordWallByIdEntity, GetWordWallByIdParameters> {
  BaseRepository baseRepository;

  GetWordWallByIdUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetWordWallByIdEntity>> call({
    required GetWordWallByIdParameters parameter,
  }) async {
    return await baseRepository.getWordWallById(
      wordWallId: parameter.wordWallId,
    );
  }
}

class GetWordWallByIdParameters {
  final int wordWallId;

  GetWordWallByIdParameters({required this.wordWallId});
}
