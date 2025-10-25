// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatisticsModel _$StatisticsModelFromJson(Map json) => StatisticsModel(
      confirmedOrders: json['ConfirmedOrders'] as int?,
      acceptedOrders: json['AcceptedOrders'] as int?,
      pickedUpOrders: json['PickedUpOrders'] as int?,
      droppedOffOrders: json['DroppedOffOrders'] as int?,
      cancelledOrders: json['CancelledOrders'] as int?,
      noCaptainFoundOrders: json['NoCaptainFoundOrders'] as int?,
    );

Map<String, dynamic> _$StatisticsModelToJson(StatisticsModel instance) =>
    <String, dynamic>{
      'ConfirmedOrders': instance.confirmedOrders,
      'AcceptedOrders': instance.acceptedOrders,
      'PickedUpOrders': instance.pickedUpOrders,
      'DroppedOffOrders': instance.droppedOffOrders,
      'CancelledOrders': instance.cancelledOrders,
      'NoCaptainFoundOrders': instance.noCaptainFoundOrders,
    };
