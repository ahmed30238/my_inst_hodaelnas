import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/data/models/sessions/rate_meeting_session/rate_meting_session_to_json.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

class RateMeetingSessionUseCase
    extends BaseUseCase<NoReturnDataEntity, RateMeetingSessionToJson> {
  final BaseRepository baseRepository;

  RateMeetingSessionUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, NoReturnDataEntity>> call({
    required RateMeetingSessionToJson parameter,
  }) async {
    return await baseRepository.rateMeetingSession(data: parameter);
  }
}
