import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_session_content_using_session_id_entity.dart';

class GetSessionContentUsingSessionIdUseCase
    extends
        BaseUseCase<
          GetSessionContentUsingSessionIdEntity,
          GetSessionContentUsingSessionIdParameters
        > {
  final BaseRepository baseRepository;

  GetSessionContentUsingSessionIdUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetSessionContentUsingSessionIdEntity>> call({
    required GetSessionContentUsingSessionIdParameters parameter,
  }) async {
    return await baseRepository.getSessionContentUsingSessionId(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionContentUsingSessionIdParameters {
  final int sessionId;
  final int currentPage;
  final int perPage;

  GetSessionContentUsingSessionIdParameters({
    required this.sessionId,
    required this.perPage,
    required this.currentPage,
  });
}
