// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderInfo _$OrderInfoFromJson(Map json) => OrderInfo(
      json['Id'] as String,
      json['SerialNumber'] as String,
      DefinedLocation.fromJson(
          Map<String, dynamic>.from(json['PickUpLocation'] as Map)),
      DefinedLocation.fromJson(
          Map<String, dynamic>.from(json['DropOffLocation'] as Map)),
      DateTime.parse(json['StartTime'] as String),
      json['ConfirmationTime'] == null
          ? null
          : DateTime.parse(json['ConfirmationTime'] as String),
      json['AcceptanceTime'] == null
          ? null
          : DateTime.parse(json['AcceptanceTime'] as String),
      json['PickUpTime'] == null
          ? null
          : DateTime.parse(json['PickUpTime'] as String),
      json['DropOffTime'] == null
          ? null
          : DateTime.parse(json['DropOffTime'] as String),
      $enumDecode(_$OrderStatusEnumMap, json['OrderStatus']),
      json['Route'] as String?,
    );

Map<String, dynamic> _$OrderInfoToJson(OrderInfo instance) => <String, dynamic>{
      'Id': instance.id,
      'SerialNumber': instance.serialNumber,
      'PickUpLocation': instance.pickUpLocation.toJson(),
      'DropOffLocation': instance.dropOffLocation.toJson(),
      'StartTime': instance.startTime.toIso8601String(),
      'ConfirmationTime': instance.confirmationTime?.toIso8601String(),
      'AcceptanceTime': instance.acceptanceTime?.toIso8601String(),
      'PickUpTime': instance.pickUpTime?.toIso8601String(),
      'DropOffTime': instance.dropOffTime?.toIso8601String(),
      'OrderStatus': _$OrderStatusEnumMap[instance.orderStatus]!,
      'Route': instance.route,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.unConfirmed: 0,
  OrderStatus.confirmed: 1,
  OrderStatus.accepted: 2,
  OrderStatus.captainPickedUp: 3,
  OrderStatus.captainDroppedOff: 4,
  OrderStatus.canceledByClient: 5,
  OrderStatus.canceledByCaptain: 6,
  OrderStatus.noCaptainsFound: 7,
};
