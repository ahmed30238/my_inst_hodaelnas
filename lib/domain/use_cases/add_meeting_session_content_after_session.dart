import 'package:dartz/dartz.dart';
import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/core/no_return_data_model/no_return_data_entity.dart';
import 'package:eazifly/domain/base_repo/repo.dart';

import '../../data/models/sessions/add_meeting_session_content_to_json.dart';

class AddMeetingSessionContentAfterSessionUseCase
    extends
        BaseUsecase<
          NoReturnDataEntity,
          AddMeetingSessionContentAfterSessionParameters
        > {
  BaseRepository baseRepository;

  AddMeetingSessionContentAfterSessionUseCase({required this.baseRepository});

  @override
  Future<Either<Failure, NoReturnDataEntity>> call({
    required AddMeetingSessionContentAfterSessionParameters parameter,
  }) async {
    return await baseRepository.addMeetingSessionContentAfterSession(
      data: parameter.data,
    );
  }
}

class AddMeetingSessionContentAfterSessionParameters {
  final AddMeetingSessionContentAfterSessionToJson data;

  AddMeetingSessionContentAfterSessionParameters({required this.data});
}
