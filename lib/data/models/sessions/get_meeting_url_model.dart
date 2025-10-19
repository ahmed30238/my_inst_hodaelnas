import 'package:eazifly/domain/entities/get_meeting_url_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_meeting_url_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMeetingUrlModel extends GetMeetingUrlEntity {
  GetMeetingUrlModel();

  factory GetMeetingUrlModel.fromJson(Map<String, dynamic> json) =>
      _$GetMeetingUrlModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMeetingUrlModelToJson(this);
}
