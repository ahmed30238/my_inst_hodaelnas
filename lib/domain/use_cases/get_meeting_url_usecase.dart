import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/base_repo/repo.dart';
import 'package:eazifly/domain/entities/get_meeting_url_entity.dart';

class GetMeetingUrlUseCase
    extends BaseUseCase<GetMeetingUrlEntity, GetMeetingUrlParameters> {
  final BaseRepository baseRepository;

  GetMeetingUrlUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, GetMeetingUrlEntity>> call({
    required GetMeetingUrlParameters parameter,
  }) async {
    return await baseRepository.getMeetingUrl(sessionId: parameter.sessionId);
  }
}

class GetMeetingUrlParameters {
  final int sessionId;

  GetMeetingUrlParameters({required this.sessionId});
}
