import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_session_details_entities.dart';

class GetSessionDetailsUsecase
    extends
        BaseUseCase<GetSessionDetailsEntities, GetSessionDetailsParameters> {
  final BaseRepository baseRepository;

  GetSessionDetailsUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetSessionDetailsEntities>> call({
    required GetSessionDetailsParameters parameter,
  }) async {
    return await baseRepository.getSessionDetails(
      sessionId: parameter.sessionId,
    );
  }
}

class GetSessionDetailsParameters {
  final int sessionId;
  GetSessionDetailsParameters(this.sessionId);
}
