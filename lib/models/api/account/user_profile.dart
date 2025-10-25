import 'package:json_annotation/json_annotation.dart';

part 'user_profile.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class UserProfile {
  String id;

  String name;

  String mobileNumber;

  double rating;

  String profilePhoto;

  UserProfile(
      this.id, this.name, this.mobileNumber, this.rating, this.profilePhoto);

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileToJson(this);
}
