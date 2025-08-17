import 'package:eazifly/data/models/hosts/show_all_hosts_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ShowAllHostsEntities {
  @JsonKey(name: "data")
  List<ShowAllHostsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  ShowAllHostsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class ShowAllHostsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "icon")
  dynamic icon;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "link")
  dynamic link;

  ShowAllHostsDatumEntities({
    this.id,
    this.title,
    this.icon,
    this.type,
    this.link,
  });
}