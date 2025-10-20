import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/get_pending_links_model/get_pending_links_model.dart';

class GetPendingLinksEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetPendingLinksDatumModel>? data;

  GetPendingLinksEntity({
    this.data,
    super.links,
    super.message,
    super.meta,
    super.status,
  });
}

class GetPendingLinksDatumEntity {
  int? id;
  String? link;
  @JsonKey(name: "instructor_name")
  String? instructorName;
  @JsonKey(name: "instructor_image")
  String? instructorImage;
  @JsonKey(name: "instructor_email")
  String? instructorEmail;
  @JsonKey(name: "title")
  String? meetingTitle;
  @JsonKey(name: "instructor_phone")
  String? instructorPhone;
  String? status;

  GetPendingLinksDatumEntity({
    this.id,
    this.link,
    this.instructorName,
    this.instructorImage,
    this.instructorEmail,
    this.meetingTitle,
    this.instructorPhone,
    this.status,
  });
}
