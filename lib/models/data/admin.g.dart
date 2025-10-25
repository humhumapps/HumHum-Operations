// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Admin _$AdminFromJson(Map json) => Admin(
      json['Id'] as String,
      json['Name'] as String,
      json['MobileNumber'] as String,
      json['Email'] as String,
      json['ProfilePhoto'] as String?,
      json['Uid'] as String,
    );

Map<String, dynamic> _$AdminToJson(Admin instance) => <String, dynamic>{
      'Id': instance.id,
      'Name': instance.name,
      'MobileNumber': instance.mobileNumber,
      'Email': instance.email,
      'ProfilePhoto': instance.profilePhoto,
      'Uid': instance.uid,
    };
