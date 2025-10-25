// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransferOrderModel _$TransferOrderModelFromJson(Map json) => TransferOrderModel(
      json['OrderId'] as String,
      json['CaptainId'] as String,
    );

Map<String, dynamic> _$TransferOrderModelToJson(TransferOrderModel instance) =>
    <String, dynamic>{
      'OrderId': instance.orderId,
      'CaptainId': instance.captainId,
    };
