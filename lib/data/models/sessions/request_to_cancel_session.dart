import 'package:eazifly/domain/entities/post_cancel_session_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'request_to_cancel_session.g.dart';

@JsonSerializable(explicitToJson: true)
class PostCancelSessionModel extends PostCancelSessionEntities{


  PostCancelSessionModel();

  factory PostCancelSessionModel.fromJson(Map<String, dynamic> json) =>
      _$PostCancelSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostCancelSessionModelToJson(this);
}
