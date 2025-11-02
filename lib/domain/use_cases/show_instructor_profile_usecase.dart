import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/show_instructor_profile_entities.dart';

class ShowInstructorProfileUseCase
    extends
        BaseUseCase<
          ShowInstructorProfileEntities,
          ShowInstructorProfileParameters
        > {
  BaseRepository baseRepository;

  ShowInstructorProfileUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, ShowInstructorProfileEntities>> call({
    required ShowInstructorProfileParameters parameter,
  }) async {
    return await baseRepository.showInstructorProfile(
      instructorId: parameter.instructorId,
    );
  }
}

class ShowInstructorProfileParameters {
  final int instructorId;

  ShowInstructorProfileParameters({required this.instructorId});
}
