import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/sessions/request_cancel_session_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';

class PostCancelSessionUsecase
    extends
        BaseUseCase<PostCancelSessionEntities, PostCancelSessionParameters> {
  final BaseRepository baseRepository;

  PostCancelSessionUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, PostCancelSessionEntities>> call({
    required PostCancelSessionParameters parameter,
  }) async {
    return await baseRepository.postCancelSession(data: parameter.data);
  }
}

class PostCancelSessionParameters {
  final PostCancelSessionToJson data;

  PostCancelSessionParameters({required this.data});
}
