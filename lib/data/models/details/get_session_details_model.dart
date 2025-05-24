// import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
// import 'package:eazifly/domain/entities/get_my_sessions.dart';
// import 'package:json_annotation/json_annotation.dart';

// part 'get_session_details_model.g.dart';

// @JsonSerializable(explicitToJson: true)
// class GetSessionDetailsModel extends GetMySessionsEntities {
//   GetSessionDetailsModel();

//   factory GetSessionDetailsModel.fromJson(Map<String, dynamic> json) =>
//       _$GetSessionDetailsModelFromJson(json);

//   Map<String, dynamic> toJson() => _$GetSessionDetailsModelToJson(this);
// }

// @JsonSerializable(explicitToJson: true)
// class GetSessionDetailsDatumModel extends SessionsDatumEntities {
//   GetSessionDetailsDatumModel();

//   factory GetSessionDetailsDatumModel.fromJson(Map<String, dynamic> json) =>
//       _$GetSessionDetailsDatumModelFromJson(json);

//   Map<String, dynamic> toJson() => _$GetSessionDetailsDatumModelToJson(this);
// }

// @JsonSerializable(explicitToJson: true)
// class GetSessionDetailsDatumUserModel extends GetMySessionsUsersEntities {
//   GetSessionDetailsDatumUserModel();

//   factory GetSessionDetailsDatumUserModel.fromJson(Map<String, dynamic> json) =>
//       _$GetSessionDetailsDatumUserModelFromJson(json);

//   Map<String, dynamic> toJson() =>
//       _$GetSessionDetailsDatumUserModelToJson(this);
// }

// To parse this JSON data, do
//
//     final getSessionDetailsModel = getSessionDetailsModelFromJson(jsonString);

import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_session_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionDetailsModel extends GetSessionDetailsEntities {
  GetSessionDetailsModel();

  factory GetSessionDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data extends SessionsDetailsDatumEntities {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class User extends GetSessionDetailsUsersEntities {
  User();

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
