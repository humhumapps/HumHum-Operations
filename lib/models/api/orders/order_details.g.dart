// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDetails _$OrderDetailsFromJson(Map json) => OrderDetails(
      json['Id'] as String,
      json['ClientId'] as String,
      UserProfile.fromJson(Map<String, dynamic>.from(json['Client'] as Map)),
      json['CaptainId'] as String?,
      json['StoreId'] as String?,
      UserProfile.fromJson(Map<String, dynamic>.from(json['Captain'] as Map)),
      json['SerialNumber'] as String,
      json['Products'] as String,
      (json['Cart'] as List<dynamic>)
          .map((e) => CartProduct.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      json['Note'] as String,
      (json['ProductsPrice'] as num).toDouble(),
      (json['VatValue'] as num?)?.toDouble(),
      (json['DeliveryPrice'] as num).toDouble(),
      (json['CaptainPayment'] as num).toDouble(),
      Coupon.fromJson(Map<String, dynamic>.from(json['Coupon'] as Map)),
      (json['Wallet'] as num?)?.toDouble(),
      (json['NetAmount'] as num).toDouble(),
      json['Distance'] as int,
      json['Route'] as String,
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
      $enumDecodeNullable(_$PaymentMethodEnumMap, json['PaymentMethod']),
    );

Map<String, dynamic> _$OrderDetailsToJson(OrderDetails instance) =>
    <String, dynamic>{
      'Id': instance.id,
      'ClientId': instance.clientId,
      'Client': instance.client.toJson(),
      'CaptainId': instance.captainId,
      'StoreId': instance.storeId,
      'Captain': instance.captain.toJson(),
      'SerialNumber': instance.serialNumber,
      'Products': instance.products,
      'Cart': instance.cart.map((e) => e.toJson()).toList(),
      'Note': instance.note,
      'ProductsPrice': instance.productsPrice,
      'VatValue': instance.vatValue,
      'DeliveryPrice': instance.deliveryPrice,
      'CaptainPayment': instance.captainPayment,
      'Coupon': instance.coupon.toJson(),
      'Wallet': instance.wallet,
      'NetAmount': instance.netAmount,
      'Distance': instance.distance,
      'Route': instance.route,
      'PickUpLocation': instance.pickUpLocation.toJson(),
      'DropOffLocation': instance.dropOffLocation.toJson(),
      'StartTime': instance.startTime.toIso8601String(),
      'ConfirmationTime': instance.confirmationTime?.toIso8601String(),
      'AcceptanceTime': instance.acceptanceTime?.toIso8601String(),
      'PickUpTime': instance.pickUpTime?.toIso8601String(),
      'DropOffTime': instance.dropOffTime?.toIso8601String(),
      'OrderStatus': _$OrderStatusEnumMap[instance.orderStatus]!,
      'PaymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod],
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

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 0,
  PaymentMethod.stcPay: 1,
  PaymentMethod.applePay: 2,
  PaymentMethod.mada: 3,
  PaymentMethod.visa: 4,
  PaymentMethod.mastercard: 5,
  PaymentMethod.creditCard: 6,
};
