// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_my_students.dart';

class GetMyStudentsUseCase
    extends BaseUseCase<GetMyStudentsEntity, GetMyStudentsParameters> {
  BaseRepository baseRepository;

  GetMyStudentsUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetMyStudentsEntity>> call({
    required GetMyStudentsParameters parameter,
  }) async {
    return await baseRepository.getMyStudents(
      perPage: parameter.perPage,
      currentPage: parameter.currentPage,
      name: parameter.name,
      phone: parameter.phone,
    );
  }
}

class GetMyStudentsParameters {
  final int perPage;
  final int currentPage;
  final String? name;
  final String? phone;

  GetMyStudentsParameters({
    required this.perPage,
    required this.currentPage,
    this.name,
    this.phone,
  });
}
