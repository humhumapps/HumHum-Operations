// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_filters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataFilters _$DataFiltersFromJson(Map json) => DataFilters(
      notAcceptedOrders: json['NotAcceptedOrders'] as bool,
      acceptedByCaptain: json['AcceptedByCaptain'] as bool,
      captainPickedUp: json['CaptainPickedUp'] as bool,
      captainDroppedOff: json['CaptainDroppedOff'] as bool,
      canceledByClient: json['CanceledByClient'] as bool,
      canceledByCaptain: json['CanceledByCaptain'] as bool,
      noCaptainsFound: json['NoCaptainsFound'] as bool,
      ordersTimeFilter:
          $enumDecode(_$OrderTimeFilterEnumMap, json['OrdersTimeFilter']),
      captainsFilter:
          $enumDecode(_$CaptainFilterEnumMap, json['CaptainsFilter']),
    );

Map<String, dynamic> _$DataFiltersToJson(DataFilters instance) =>
    <String, dynamic>{
      'NotAcceptedOrders': instance.notAcceptedOrders,
      'AcceptedByCaptain': instance.acceptedByCaptain,
      'CaptainPickedUp': instance.captainPickedUp,
      'CaptainDroppedOff': instance.captainDroppedOff,
      'CanceledByClient': instance.canceledByClient,
      'CanceledByCaptain': instance.canceledByCaptain,
      'NoCaptainsFound': instance.noCaptainsFound,
      'OrdersTimeFilter': _$OrderTimeFilterEnumMap[instance.ordersTimeFilter]!,
      'CaptainsFilter': _$CaptainFilterEnumMap[instance.captainsFilter]!,
    };

const _$OrderTimeFilterEnumMap = {
  OrderTimeFilter.all: 0,
  OrderTimeFilter.fifteenMinutes: 1,
  OrderTimeFilter.thirteenMinutes: 2,
  OrderTimeFilter.fortyFiveMinutes: 3,
  OrderTimeFilter.oneHour: 4,
  OrderTimeFilter.twoHours: 5,
  OrderTimeFilter.threeHours: 6,
  OrderTimeFilter.sixHours: 7,
  OrderTimeFilter.twentyFourHours: 8,
};

const _$CaptainFilterEnumMap = {
  CaptainFilter.all: 0,
  CaptainFilter.companiesCaptains: 1,
  CaptainFilter.hasSalary: 2,
  CaptainFilter.hasNoSalary: 3,
};
