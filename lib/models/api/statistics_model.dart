import 'package:json_annotation/json_annotation.dart';

part 'statistics_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class StatisticsModel {
  int? confirmedOrders;

  int? acceptedOrders;

  int? pickedUpOrders;

  int? droppedOffOrders;

  int? cancelledOrders;

  int? noCaptainFoundOrders;

  StatisticsModel(
      {this.confirmedOrders,
      this.acceptedOrders,
      this.pickedUpOrders,
      this.droppedOffOrders,
      this.cancelledOrders,
      this.noCaptainFoundOrders});

  /*  int? freeCaptains;

  int? captainsWithOneOrder;

  int? captainsWithTwoOrders;

  int? captainsWithSalary;*/

  factory StatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticsModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsModelToJson(this);
}
