import 'package:app_links/app_links.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/routes/router.dart';
import 'package:flutter/material.dart';

class DeepLinkService {
  static final _appLinks = AppLinks();

  static void init() {
    // لو التطبيق كان مغلق وفتح من لينك
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) _handleLink(uri);
    });

    // لو التطبيق شغال في الخلفية
    _appLinks.uriLinkStream.listen((uri) {
      _handleLink(uri);
    });
  }

  static void _handleLink(Uri uri) {
    // https://api.hodaelnas.online/lecture/123
    final segments = uri.pathSegments;

    if (segments.isEmpty) return;

    if (segments[0] == 'lecture' && segments.length > 1) {
      final sessionId = int.tryParse(segments[1]) ?? -1;

      // نستنى لحد ما الـ navigator يكون جاهز
      WidgetsBinding.instance.addPostFrameCallback((_) {
        navKey.currentState?.pushNamed(
          RoutePaths.lectureView,
          arguments: sessionId,
        );
      });
    }
  }
}