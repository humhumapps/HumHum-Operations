import 'package:humhum_admin/models/api/captains/captain_filter.dart';
import 'package:humhum_admin/models/api/orders/order_time_filter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'data_filters.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class DataFilters {
  bool notAcceptedOrders;

  bool acceptedByCaptain;

  bool captainPickedUp;

  bool captainDroppedOff;

  bool canceledByClient;

  bool canceledByCaptain;

  bool noCaptainsFound;

  OrderTimeFilter ordersTimeFilter;

  CaptainFilter captainsFilter;

  DataFilters({
    required this.notAcceptedOrders,
    required this.acceptedByCaptain,
    required this.captainPickedUp,
    required this.captainDroppedOff,
    required this.canceledByClient,
    required this.canceledByCaptain,
    required this.noCaptainsFound,
    required this.ordersTimeFilter,
    required this.captainsFilter,
  });

  factory DataFilters.fromJson(Map<String, dynamic> json) =>
      _$DataFiltersFromJson(json);

  Map<String, dynamic> toJson() => _$DataFiltersToJson(this);
}
