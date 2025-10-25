import 'dart:js';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/app.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:humhum_admin/services/firebase_services.dart';

import 'misc/const.dart';

Future<void> main() async {
  //HttpOverrides.global = MyHttpOverrides();

  WidgetsFlutterBinding.ensureInitialized();

  final serverConfiguration =
      JsObject.fromBrowserObject(context["ServerConfiguration"]);

  Const.domain = serverConfiguration["Domain"];
  Const.serverUrl = "https://${Const.domain}/%s/%s/%s";

  initializeServices();

  usePathUrlStrategy();

  Const.webPushKey = serverConfiguration["WebPushKey"];

  final String language = serverConfiguration["Language"];

  final firebaseOptions = FirebaseOptions(
    apiKey: serverConfiguration["ApiKey"],
    appId: serverConfiguration["AppId"],
    messagingSenderId: serverConfiguration["MessagingSenderId"],
    projectId: serverConfiguration["ProjectId"],
  );

  await GetIt.instance
      .get<FirebaseServices>()
      .initialize(language, firebaseOptions);

  runApp(HumHumAdmin(language: language));
}

/*class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}*/
