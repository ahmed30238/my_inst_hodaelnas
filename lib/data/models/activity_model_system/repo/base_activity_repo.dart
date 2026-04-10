import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:eazifly/core/network/api_constances.dart';
import 'package:eazifly/core/network/networkcall.dart';
import '../../../../domain/entities/activities/show_activity_system/base_activity_entity.dart';
import '../activity_model_factory.dart';

abstract class IActivityRepository {
  Future<List<ActivityEntity>> getActivities({String? folderId});

  Future<ActivityEntity> getActivityById(int id);
}

class ActivityRepository implements IActivityRepository {

  const ActivityRepository();

  @override
  Future<List<ActivityEntity>> getActivities({String? folderId}) async {
    final response = await NetworkCall().get(
      path: '${ApiConstance.apiUrl}activities',
      queryParameters: folderId != null ? {'folder_id': folderId} : null,
    );
    return ActivityFactory.fromListJson(response?.data as Map<String, dynamic>);
  }

  @override
  Future<ActivityEntity> getActivityById(int id) async {
    final url = '${ApiConstance.apiUrl}activities/show/$id';
    log("url $url");
    final response = await NetworkCall().get(path: url);
    log("response data: ${response?.data}"); // ← شوف الـ structure
    log("response? type: ${response?.data.runtimeType}"); // ← شوف النوع
    return ActivityFactory.fromDetailJson(
      response?.data as Map<String, dynamic>,
    );
  }
}
