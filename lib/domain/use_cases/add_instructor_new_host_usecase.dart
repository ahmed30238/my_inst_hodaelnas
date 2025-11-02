import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/hosts/add_instructor_new_host_tojson.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/add_instructor_new_host_entities.dart';

class AddInstructorNewHostUseCase
    extends
        BaseUseCase<
          AddInstructorNewHostEntities,
          AddInstructorNewHostParameters
        > {
  BaseRepository baseRepository;

  AddInstructorNewHostUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, AddInstructorNewHostEntities>> call({
    required AddInstructorNewHostParameters parameter,
  }) async {
    return await baseRepository.addInstructorNewHost(data: parameter.data);
  }
}

class AddInstructorNewHostParameters {
  final AddInstructorNewHostToJson data;

  AddInstructorNewHostParameters({required this.data});
}
