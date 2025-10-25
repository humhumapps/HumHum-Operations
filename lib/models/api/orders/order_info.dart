import 'package:humhum_admin/models/api/orders/defined_location.dart';
import 'package:humhum_admin/models/data/order_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_info.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class OrderInfo {
  String id;

  String serialNumber;

  DefinedLocation pickUpLocation;

  DefinedLocation dropOffLocation;

  DateTime startTime;

  DateTime? confirmationTime;

  DateTime? acceptanceTime;

  DateTime? pickUpTime;

  DateTime? dropOffTime;

  OrderStatus orderStatus;

  String? route;

  OrderInfo(this.id, this.serialNumber, this.pickUpLocation, this.dropOffLocation, this.startTime,
      this.confirmationTime, this.acceptanceTime, this.pickUpTime, this.dropOffTime, this.orderStatus, this.route);

  factory OrderInfo.fromJson(Map<String, dynamic> json) => _$OrderInfoFromJson(json);

  Map<String, dynamic> toJson() => _$OrderInfoToJson(this);
}
