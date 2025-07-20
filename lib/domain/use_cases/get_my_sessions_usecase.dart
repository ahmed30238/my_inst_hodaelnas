// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';

class GetMySessionsUsecase
    extends BaseUsecase<GetMySessionsEntity, GetMySessionsParameters> {
  BaseRepository baseRepository;
  GetMySessionsUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, GetMySessionsEntity>> call(
      {required GetMySessionsParameters parameter}) async {
    return await baseRepository.getMySession(
        date: parameter.date,
        currentPage: parameter.currentPage,
        perPage: parameter.perPage);
  }
}

class GetMySessionsParameters {
  String? date;
  int perPage;
  int currentPage;
  GetMySessionsParameters({
    this.date,
    required this.perPage,
    required this.currentPage,
  });
}
