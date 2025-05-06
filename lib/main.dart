import 'package:eazifly/app.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/service_locator/service_locator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:requests_inspector/requests_inspector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator().init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await GetStorage.init();
  await TokenUtil.loadTokenToMemory();

  runApp(
    const RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true, //kReleaseMode,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: MyApp(),
    ),
  );
}
