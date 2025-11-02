import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';

class ShowUserProfileUsecase
    extends BaseUseCase<ShowUserProfileEntities, UserProfileParameters> {
  BaseRepository baseRepository;
  ShowUserProfileUsecase({required this.baseRepository});
  @override
  Future<Either<Failure, ShowUserProfileEntities>> call({
    required UserProfileParameters parameter,
  }) async {
    return await baseRepository.showUserProfile(
      userId: parameter.userId,
      programId: parameter.programId,
    );
  }
}

class UserProfileParameters {
  final int userId;
  final int programId;

  UserProfileParameters({required this.userId, required this.programId});
}
