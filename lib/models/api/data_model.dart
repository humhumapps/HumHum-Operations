import 'package:humhum_admin/models/api/captains/captain_info.dart';
import 'package:humhum_admin/models/api/orders/order_info.dart';
import 'package:humhum_admin/models/api/statistics_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'data_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class DataModel {
  StatisticsModel statistics;

  List<OrderInfo> orders;

  List<CaptainInfo> captains;

  DataModel(this.statistics, this.orders, this.captains);

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}
