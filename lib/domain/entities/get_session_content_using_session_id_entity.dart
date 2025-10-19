import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';
import '../../data/models/sessions/get_session_content_using_session_id_model.dart';

class GetSessionContentUsingSessionIdEntity {
  @JsonKey(name: "data")
  List<SessionContentDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetSessionContentUsingSessionIdEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
    this.links,
  });
}

int? customInt(val) => int.tryParse(val?.toString() ?? '');

class SessionContentDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "duration", fromJson: customInt)
  int? duration;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "sort")
  String? sort;
  @JsonKey(name: "checked")
  bool? checked;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  SessionContentDatumEntity({
    this.id,
    this.programId,
    this.program,
    this.title,
    this.description,
    this.createdAt,
    this.type,
    this.duration,
    this.sort,
    this.checked,
  });
}
