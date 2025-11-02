import 'package:json_annotation/json_annotation.dart';

class GeneralStatusEntity {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "color")
  String? color;
  @JsonKey(name: "key")
  String? key;

  GeneralStatusEntity({this.label, this.color, this.key});
}
