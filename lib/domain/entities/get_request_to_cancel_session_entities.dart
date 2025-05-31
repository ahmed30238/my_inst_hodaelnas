import 'package:eazifly/data/models/details/get_request_to_cancel_session_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetRequestToCancelSessionEntities {
  @JsonKey(name: "data")
  List<GetRequestToCancelSessionsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetRequestToCancelSessionEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetRequestToCancelSessionsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "reason")
  String? reason;
  @JsonKey(name: "notes")
  dynamic notes;
  GetRequestToCancelSessionsDatumEntities({
    this.id,
    this.status,
    this.reason,
    this.notes,
  });
}
