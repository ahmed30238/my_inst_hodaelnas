import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import '../../core/base_usecase/base_usecase.dart';
import '../entities/change_session_status_to_started_entity.dart';
import 'change_session_status_usecase.dart';

class ChangeSessionStatusToStartedUseCase
    extends
        BaseUseCase<
          ChangeSessionStatusToStartedEntity,
          ChangeSessionStatusParameters
        > {
  final BaseRepository baseRepository;

  ChangeSessionStatusToStartedUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ChangeSessionStatusToStartedEntity>> call({
    required ChangeSessionStatusParameters parameter,
  }) async {
    return await baseRepository.changeSessionStatusToStarted(
      data: parameter.data,
    );
  }
}
