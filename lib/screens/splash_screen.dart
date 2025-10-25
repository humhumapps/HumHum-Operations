import 'dart:convert';
import 'dart:html';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/api_codes.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/misc/routes.dart';
import 'package:humhum_admin/misc/settings_const.dart';
import 'package:humhum_admin/misc/utils.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/data/admin.dart';
import 'package:humhum_admin/services/account_api_service.dart';
import 'package:humhum_admin/services/firebase_services.dart';
import 'package:humhum_admin/stores/application_store.dart';
import 'package:humhum_admin/stores/ui/splash_screen_store.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreen();
}

class _SplashScreen extends State<SplashScreen> {
  late final _appStore = GetIt.instance.get<ApplicationStore>();
  late final _firebaseServices = GetIt.instance.get<FirebaseServices>();
  late final _accountService = GetIt.instance.get<AccountApiService>();

  final _store = SplashScreenStore(false);

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () async => checkAccount());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.maxFinite,
        height: double.maxFinite,
        color: AppTheme.backgroundColor,
        child: const Center(
          child: CircularProgressIndicator(
            value: null,
          ),
        ),
      ),
    );
  }

  Future<void> checkAccount() async {
    if (SchedulerBinding.instance.schedulerPhase != SchedulerPhase.idle) {
      await SchedulerBinding.instance.endOfFrame;
    }

    _store.setDidStop(true);

    final String? adminJson = window.localStorage[SettingsConst.adminAccount];

    if (adminJson == null) {
      _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.loginScreen);

      return;
    }

    final Admin? admin = Admin.fromJsonSafely(adminJson);

    if (admin == null) {
      _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.loginScreen);

      return;
    }

    final String? token = await _firebaseServices.getToken();

    final ApiResponse apiResponse =
        await _accountService.getAdmin(uid: admin.uid, token: token);

    if (apiResponse.httpStatusCode == HttpStatus.unauthorized) {
      _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.loginScreen);

      return;
    }

    if (apiResponse.error && apiResponse.code != ApiCodes.connectionFailed) {
      final errorMessage = Utils.getErrorMessages(
                  apiResponse, _appStore.navigatorKey.currentContext!)
              .firstOrNull ??
          AppTr.of(_appStore.navigatorKey.currentContext!).errorGeneral;

      await Utils.showAlert(
          _appStore.navigatorKey.currentContext!,
          AppTr.of(_appStore.navigatorKey.currentContext!).appName,
          errorMessage);

      if (Utils.shouldSignOut(apiResponse.code)) {
        _appStore.navigatorKey.currentState!.restorablePushNamedAndRemoveUntil(
            Routes.loginScreen, (route) => false);
      }

      return;
    }

    if (apiResponse.data != null) {
      final Admin updatedAdmin = Admin.fromJson(apiResponse.data!);

      window.localStorage[SettingsConst.adminAccount] =
          jsonEncode(apiResponse.data!);

      _appStore.admin = updatedAdmin;
    } else {
      _appStore.admin = admin;
    }

    _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.homeScreen);
  }
}
