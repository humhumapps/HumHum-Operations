// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'captain_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CaptainInfo _$CaptainInfoFromJson(Map json) => CaptainInfo(
      json['Id'] as String,
      json['Company'] == null
          ? null
          : CompanyInfo.fromJson(
              Map<String, dynamic>.from(json['Company'] as Map)),
      (json['CurrentOrders'] as List<dynamic>).map((e) => e as String).toList(),
      json['Name'] as String,
      json['MobileNumber'] as String,
      (json['Rating'] as num).toDouble(),
      json['ProfilePhoto'] as String,
      _$JsonConverterFromJson<List<dynamic>, LatLng>(
          json['Location'], const LatLngConverter().fromJson),
      _$JsonConverterFromJson<String, DateTime>(json['LastLocationUpdate'],
          const DateTimeConverter.forLocalTime().fromJson),
      json['HasSalary'] as bool,
    );

Map<String, dynamic> _$CaptainInfoToJson(CaptainInfo instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'Company': instance.company?.toJson(),
      'CurrentOrders': instance.currentOrders,
      'Name': instance.name,
      'MobileNumber': instance.mobileNumber,
      'Rating': instance.rating,
      'ProfilePhoto': instance.profilePhoto,
      'Location': _$JsonConverterToJson<List<dynamic>, LatLng>(
          instance.location, const LatLngConverter().toJson),
      'LastLocationUpdate': _$JsonConverterToJson<String, DateTime>(
          instance.lastLocationUpdate,
          const DateTimeConverter.forLocalTime().toJson),
      'HasSalary': instance.hasSalary,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
