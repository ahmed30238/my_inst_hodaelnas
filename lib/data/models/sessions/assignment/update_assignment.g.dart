// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_assignment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateSessionAssignmentModel _$UpdateSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    UpdateSessionAssignmentModel()
      ..data = json['data'] == null
          ? null
          : UpdateSessionAssignmentDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$UpdateSessionAssignmentModelToJson(
        UpdateSessionAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

UpdateSessionAssignmentDataModel _$UpdateSessionAssignmentDataModelFromJson(
        Map<String, dynamic> json) =>
    UpdateSessionAssignmentDataModel();

Map<String, dynamic> _$UpdateSessionAssignmentDataModelToJson(
        UpdateSessionAssignmentDataModel instance) =>
    <String, dynamic>{};
