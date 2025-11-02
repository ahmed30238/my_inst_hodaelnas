import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/balance/post_withdraw_request_to_json.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';

class PostWithdrawRequestUsecase
    extends
        BaseUseCase<
          PostWithdrawRequestEntities,
          PostWithdrawRequestParameters
        > {
  final BaseRepository baseRepository;

  PostWithdrawRequestUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, PostWithdrawRequestEntities>> call({
    required PostWithdrawRequestParameters parameter,
  }) async {
    return await baseRepository.postWithdrawRequest(data: parameter.data);
  }
}

class PostWithdrawRequestParameters {
  final PostWithdrawRequestToJson data;

  PostWithdrawRequestParameters({required this.data});
}
