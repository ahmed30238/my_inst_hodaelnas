import 'package:eazifly/data/models/activity_model_system/word_wall_model.dart';
import '../../../domain/entities/activities/show_activity_system/base_activity_entity.dart';
import 'flash_card_model.dart';
import 'media_model.dart';

class ActivityFactory {
  static final _registry =
      <String, ActivityEntity Function(Map<String, dynamic>)>{
    ActivityTypes.flashCard: FlashCardModel.fromJson,
    ActivityTypes.wordWall: WordWallModel.fromJson,
    ActivityTypes.media: MediaModel.fromJson,
  };

  static ActivityEntity fromJson(Map<String, dynamic> json) {
    final type = (json['activity_type'] as String? ?? '').trim().toLowerCase();
    
    if (type.isEmpty) {
      throw UnsupportedActivityTypeException('unknown');
    }

    final builder = _registry[type];

    if (builder == null) {
      if (!ActivityTypes.isSupported(type)) {
        throw UnsupportedActivityTypeException(type);
      }
      throw UnsupportedActivityTypeException(type);
    }

    return _wrapResult(builder, json, type);
  }

  static ActivityEntity _wrapResult(
    ActivityEntity Function(Map<String, dynamic>) builder,
    Map<String, dynamic> json,
    String type,
  ) {
    try {
      return builder(json);
    } catch (e) {
      throw ActivityParseException(type, e.toString());
    }
  }

  static List<ActivityEntity> fromListJson(Map<String, dynamic> json) {
    final data = json['data'];
    if (data == null) return [];
    
    if (data is! List<dynamic>) {
      return [];
    }
    
    return data
        .whereType<Map<String, dynamic>>()
        .map((item) => _safeFromJson(item))
        .where((entity) => entity != null)
        .cast<ActivityEntity>()
        .toList();
  }

  static ActivityEntity? _safeFromJson(Map<String, dynamic> json) {
    try {
      return fromJson(json);
    } catch (e) {
      return null;
    }
  }

  static ActivityEntity fromDetailJson(Map<String, dynamic> json) {
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      throw const ActivityParseException('detail', 'Missing data field');
    }
    return fromJson(data);
  }

  static bool isSupportedActivity(String type) {
    return _registry.containsKey(type.trim().toLowerCase());
  }

  static List<String> get supportedTypes => _registry.keys.toList();
}

class UnsupportedActivityTypeException implements Exception {
  final String type;

  const UnsupportedActivityTypeException(this.type);

  @override
  String toString() => 'Unsupported activity type: "$type"';
}

class ActivityParseException implements Exception {
  final String type;
  final String cause;

  const ActivityParseException(this.type, this.cause);

  @override
  String toString() => 'Failed to parse $type activity: $cause';
}