import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';

class InstructorAvailabilityUsecase
    extends
        BaseUseCase<
          InstructorAvailabilityEntities,
          InstructorAvailabilityParameters
        > {
  final BaseRepository baseRepository;

  InstructorAvailabilityUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, InstructorAvailabilityEntities>> call({
    required InstructorAvailabilityParameters parameter,
  }) async {
    return await baseRepository.instructorAvailability(data: parameter.data);
  }
}

class InstructorAvailabilityParameters {
  PostAvailabilityTimeDataToJson data;
  InstructorAvailabilityParameters({required this.data});
}
