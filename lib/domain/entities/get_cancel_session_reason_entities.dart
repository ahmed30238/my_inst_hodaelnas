import 'package:eazifly/data/models/sessions/get_cancel_reasons.dart';
import 'package:json_annotation/json_annotation.dart';

class GetCancelSessionReasonEntities {
  @JsonKey(name: "data")
  List<GetCancelSessionReasonDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetCancelSessionReasonEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetCancelSessionReasonDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  GetCancelSessionReasonDatumEntities({
    this.id,
    this.title,
  });
}
