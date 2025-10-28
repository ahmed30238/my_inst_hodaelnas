// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_rate_options_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetRateOptionsModel _$GetRateOptionsModelFromJson(Map<String, dynamic> json) =>
    GetRateOptionsModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => GetRateOptionsDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();

Map<String, dynamic> _$GetRateOptionsModelToJson(
  GetRateOptionsModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetRateOptionsDatumModel _$GetRateOptionsDatumModelFromJson(
  Map<String, dynamic> json,
) => GetRateOptionsDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..rateFor = json['rate_for'] as String?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..titleAr = json['title_ar'] as String?;

Map<String, dynamic> _$GetRateOptionsDatumModelToJson(
  GetRateOptionsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'rate_for': instance.rateFor,
  'created_at': instance.createdAt?.toIso8601String(),
  'title_ar': instance.titleAr,
};
