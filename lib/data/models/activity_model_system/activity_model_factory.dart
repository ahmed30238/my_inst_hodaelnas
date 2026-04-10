import 'package:eazifly/data/models/activity_model_system/word_wall_model.dart';
import '../../../domain/entities/activities/show_activity_system/base_activity_entity.dart';
import 'flash_card_model.dart';
import 'media_model.dart';

class ActivityFactory {
  static final _registry =
      <String, ActivityEntity Function(Map<String, dynamic>)>{
        'flash_card': FlashCardModel.fromJson,
        'word_wall': WordWallModel.fromJson,
        'media': MediaModel.fromJson,
        // 'quiz': QuizModel.fromJson,
      };

  static ActivityEntity fromJson(Map<String, dynamic> json) {
    final type = json['activity_type'] as String? ?? '';
    final builder = _registry[type];

    if (builder == null) {
      throw UnsupportedActivityTypeException(type);
    }

    return builder(json);
  }

  static List<ActivityEntity> fromListJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>? ?? [];
    return list.map((item) => fromJson(item as Map<String, dynamic>)).toList();
  }

  static ActivityEntity fromDetailJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return fromJson(data);
  }
}

class UnsupportedActivityTypeException implements Exception {
  final String type;

  const UnsupportedActivityTypeException(this.type);

  @override
  String toString() => 'Unsupported activity_type: "$type"';
}
