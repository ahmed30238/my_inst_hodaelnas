import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_request_to_cancel_session_entities.dart';

class GetRequestToCancelSessonUsecase
    extends BaseUseCase<GetRequestToCancelSessionEntities, NoParameter> {
  final BaseRepository baseRepository;

  GetRequestToCancelSessonUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, GetRequestToCancelSessionEntities>> call({
    required NoParameter parameter,
  }) async {
    return await baseRepository.getRequestToCancelSession();
  }
}
