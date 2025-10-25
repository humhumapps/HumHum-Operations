// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_screen_store.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginScreenStore _$LoginScreenStoreFromJson(Map json) => LoginScreenStore()
  ..isConnecting = json['IsConnecting'] as bool
  ..email = json['Email'] as String?
  ..password = json['Password'] as String?;

Map<String, dynamic> _$LoginScreenStoreToJson(LoginScreenStore instance) =>
    <String, dynamic>{
      'IsConnecting': instance.isConnecting,
      'Email': instance.email,
      'Password': instance.password,
    };

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LoginScreenStore on LoginScreenBase, Store {
  late final _$isConnectingAtom =
      Atom(name: 'LoginScreenBase.isConnecting', context: context);

  @override
  bool get isConnecting {
    _$isConnectingAtom.reportRead();
    return super.isConnecting;
  }

  @override
  set isConnecting(bool value) {
    _$isConnectingAtom.reportWrite(value, super.isConnecting, () {
      super.isConnecting = value;
    });
  }

  late final _$emailAtom =
      Atom(name: 'LoginScreenBase.email', context: context);

  @override
  String? get email {
    _$emailAtom.reportRead();
    return super.email;
  }

  @override
  set email(String? value) {
    _$emailAtom.reportWrite(value, super.email, () {
      super.email = value;
    });
  }

  late final _$passwordAtom =
      Atom(name: 'LoginScreenBase.password', context: context);

  @override
  String? get password {
    _$passwordAtom.reportRead();
    return super.password;
  }

  @override
  set password(String? value) {
    _$passwordAtom.reportWrite(value, super.password, () {
      super.password = value;
    });
  }

  late final _$LoginScreenBaseActionController =
      ActionController(name: 'LoginScreenBase', context: context);

  @override
  void setIsConnecting(bool isConnecting) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setIsConnecting');
    try {
      return super.setIsConnecting(isConnecting);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEmail(String? email) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setEmail');
    try {
      return super.setEmail(email);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPassword(String? password) {
    final _$actionInfo = _$LoginScreenBaseActionController.startAction(
        name: 'LoginScreenBase.setPassword');
    try {
      return super.setPassword(password);
    } finally {
      _$LoginScreenBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isConnecting: ${isConnecting},
email: ${email},
password: ${password}
    ''';
  }
}
