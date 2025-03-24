// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';

class GetMyStudentsUsecase
    extends BaseUsecase<GetMyStudentsEntities, NoParameter> {
  BaseRepository baseRepository;
  GetMyStudentsUsecase({
    required this.baseRepository,
  });
  @override
  Future<Either<Failure, GetMyStudentsEntities>> call(
      {required NoParameter parameter}) async {
    return await baseRepository.getMyStudents();
  }
}
