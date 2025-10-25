// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataModel _$DataModelFromJson(Map json) => DataModel(
      StatisticsModel.fromJson(
          Map<String, dynamic>.from(json['Statistics'] as Map)),
      (json['Orders'] as List<dynamic>)
          .map((e) => OrderInfo.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      (json['Captains'] as List<dynamic>)
          .map((e) => CaptainInfo.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );

Map<String, dynamic> _$DataModelToJson(DataModel instance) => <String, dynamic>{
      'Statistics': instance.statistics.toJson(),
      'Orders': instance.orders.map((e) => e.toJson()).toList(),
      'Captains': instance.captains.map((e) => e.toJson()).toList(),
    };
