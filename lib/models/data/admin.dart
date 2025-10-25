import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'admin.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class Admin {
  String id;

  String name;

  String mobileNumber;

  String email;

  String? profilePhoto;

  String uid;

  Admin(this.id, this.name, this.mobileNumber, this.email, this.profilePhoto,
      this.uid);

  factory Admin.fromJson(Map<String, dynamic> json) => _$AdminFromJson(json);

  static Admin? fromJsonSafely(String json) {
    try {
      final Map<String, dynamic> jsonMap = jsonDecode(json);

      return Admin.fromJson(jsonMap);
    } catch (_) {}

    return null;
  }

  Map<String, dynamic> toJson() => _$AdminToJson(this);
}
