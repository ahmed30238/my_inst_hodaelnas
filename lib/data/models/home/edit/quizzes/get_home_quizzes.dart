import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_home_quizzes.g.dart';

@JsonSerializable(explicitToJson: true)
class GetHomeQuizzesModel extends GetHomeQuizzesEntities {
  GetHomeQuizzesModel();

  factory GetHomeQuizzesModel.fromJson(Map<String, dynamic> json) =>
      _$GetHomeQuizzesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetHomeQuizzesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetHomeQuizzesDatumModel extends GetHomeQuizzesDatumEntities {
  GetHomeQuizzesDatumModel();

  factory GetHomeQuizzesDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetHomeQuizzesDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetHomeQuizzesDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class HomeGetQuizzesStudentModel extends HomeGetQuizzesStudentEntities {
  HomeGetQuizzesStudentModel();

  factory HomeGetQuizzesStudentModel.fromJson(Map<String, dynamic> json) =>
      _$HomeGetQuizzesStudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeGetQuizzesStudentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetHomeQuizzesLinksModel extends GetHomeQuizzesLinksEntity {
  GetHomeQuizzesLinksModel();

  factory GetHomeQuizzesLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GetHomeQuizzesLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetHomeQuizzesLinksModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetHomeQuizzesMetaModel extends GetHomeQuizzesMetaEntity {
  GetHomeQuizzesMetaModel();

  factory GetHomeQuizzesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GetHomeQuizzesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetHomeQuizzesMetaModelToJson(this);
}
