// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfile _$UserProfileFromJson(Map json) => UserProfile(
      json['Id'] as String,
      json['Name'] as String,
      json['MobileNumber'] as String,
      (json['Rating'] as num).toDouble(),
      json['ProfilePhoto'] as String,
    );

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'MobileNumber': instance.mobileNumber,
      'Rating': instance.rating,
      'ProfilePhoto': instance.profilePhoto,
    };
