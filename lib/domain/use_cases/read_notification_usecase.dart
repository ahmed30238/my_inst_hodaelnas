import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/read_notification_entities.dart';

class ReadNotificationUsecase
    extends BaseUseCase<ReadNotificationEntities, ReadNotificationParameters> {
  final BaseRepository baseRepository;

  ReadNotificationUsecase({required this.baseRepository});

  @override
  Future<Either<Failure, ReadNotificationEntities>> call({
    required ReadNotificationParameters parameter,
  }) async {
    return await baseRepository.readNotification(
      notificationId: parameter.notificationId,
    );
  }
}

class ReadNotificationParameters {
  final int notificationId;

  ReadNotificationParameters({required this.notificationId});
}
