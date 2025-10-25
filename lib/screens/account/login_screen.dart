import 'dart:convert';
import 'dart:html';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/misc/routes.dart';
import 'package:humhum_admin/misc/settings_const.dart';
import 'package:humhum_admin/misc/utils.dart';
import 'package:humhum_admin/models/api/api_response.dart';
import 'package:humhum_admin/models/data/admin.dart';
import 'package:humhum_admin/services/account_api_service.dart';
import 'package:humhum_admin/stores/application_store.dart';
import 'package:humhum_admin/stores/ui/account/login_screen_store.dart';
import 'package:humhum_admin/validators/email_validator.dart';
import 'package:humhum_admin/validators/required_validator.dart';
import 'package:humhum_admin/widgets/generic/outlined_form_field.dart';
import 'package:humhum_admin/widgets/generic/password_outlined_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreen();
}

class _LoginScreen extends State<LoginScreen>
    with
        AutomaticKeepAliveClientMixin<LoginScreen>,
        RestorationMixin<LoginScreen> {
  late final _accountApiService = GetIt.instance.get<AccountApiService>();
  late final _appStore = GetIt.instance.get<ApplicationStore>();

  final _formKey = GlobalKey<FormState>();
  final _store = LoginScreenStore();

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: Container(
            color: AppTheme.backgroundColor,
            constraints: const BoxConstraints(),
            child: Observer(
              builder: (context) => _store.isConnecting
                  ? const Center(
                      child: CircularProgressIndicator(
                        value: null,
                      ),
                    )
                  : getUi(),
            ),
          ),
        ),
      ),
    );
  }

  Widget getUi() {
    return Center(
      child: FractionallySizedBox(
        heightFactor: 1,
        widthFactor: 0.6,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                "images/logo.png",
                height: 90,
                width: 90,
              ),
              const SizedBox(height: 16),
              Text(AppTr.of(context).loginPrompt,
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.maxFinite,
                child: OutlinedFormField(
                  AppTr.of(context).email,
                  _store.email,
                  EmailValidator(true, context),
                  (value) => _store.setEmail(value),
                  (value) => _store.setEmail(value),
                  TextInputAction.next,
                  TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.maxFinite,
                child: PasswordOutlinedFormField(
                  AppTr.of(context).password,
                  _store.password,
                  RequiredValidator(context),
                  (value) => _store.setPassword(value),
                  (value) => _store.setPassword(value),
                  TextInputAction.done,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.maxFinite,
                child: ElevatedButton(
                  child: Text(AppTr.of(context).login),
                  onPressed: () async => sendForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> sendForm() async {
    if (_formKey.currentState?.validate() != true) {
      return;
    }

    _formKey.currentState?.save();

    _store.setIsConnecting(true);

    final ApiResponse apiResponse =
        await _accountApiService.login(_store.email!, _store.password!);

    if (apiResponse.error) {
      _store.setIsConnecting(false);

      final AppTr appTr =
          AppTr.of(_appStore.navigatorKey.currentState!.context);

      final errorMessage = Utils.getErrorMessages(
                  apiResponse, _appStore.navigatorKey.currentState!.context)
              .firstOrNull ??
          appTr.errorGeneral;

      await Utils.showAlert(_appStore.navigatorKey.currentState!.context,
          appTr.appName, errorMessage);

      return;
    }

    window.localStorage[SettingsConst.adminAccount] =
        jsonEncode(apiResponse.data!);

    final admin = Admin.fromJson(apiResponse.data!);

    _appStore.admin = admin;

    _appStore.navigatorKey.currentState!.popAndPushNamed(Routes.homeScreen);
  }

  @override
  String? get restorationId => Routes.loginScreen;

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {}

  @override
  bool get wantKeepAlive => true;
}
