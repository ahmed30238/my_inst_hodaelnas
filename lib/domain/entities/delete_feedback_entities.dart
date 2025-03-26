// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

class DeleteFeedbackEntities extends Equatable {
  @JsonKey(name: "data")
  final dynamic data;
  @JsonKey(name: "status")
  final int? status;
  @JsonKey(name: "message")
  final String? message;
  const DeleteFeedbackEntities({
    this.data,
    this.status,
    this.message,
  });

  @override
  List<Object> get props => [data];
}
