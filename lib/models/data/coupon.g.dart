// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Coupon _$CouponFromJson(Map json) => Coupon(
      json['CouponId'] as String,
      json['SerialNumber'] as String,
      (json['Amount'] as num).toDouble(),
      $enumDecode(_$AmountTypeEnumMap, json['AmountType']),
      (json['TotalValue'] as num).toDouble(),
      json['IsCashback'] as bool,
    );

Map<String, dynamic> _$CouponToJson(Coupon instance) => <String, dynamic>{
      'CouponId': instance.couponId,
      'SerialNumber': instance.serialNumber,
      'Amount': instance.amount,
      'AmountType': _$AmountTypeEnumMap[instance.amountType]!,
      'TotalValue': instance.totalValue,
      'IsCashback': instance.isCashback,
    };

const _$AmountTypeEnumMap = {
  AmountType.value: 0,
  AmountType.percentage: 1,
};
