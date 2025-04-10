import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_my_sessions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMySessionsModel extends GetMySessionsEntities {
  GetMySessionsModel(super.data, super.status, super.message);

  factory GetMySessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SessionsDatumModel extends SessionsDatumEntities {
  SessionsDatumModel({
    required super.id,
    required super.instructor,
    required super.user,
    required super.meetingUrl,
    required super.sessionDate,
    required super.sessionTime,
    required super.sessionDatetime,
    required super.duration,
    required super.program,
    required super.status,
    required super.sessionAssignments,
  });

  factory SessionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$SessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$SessionsDatumModelToJson(this);
}
