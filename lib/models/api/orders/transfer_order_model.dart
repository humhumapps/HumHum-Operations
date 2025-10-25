import 'package:json_annotation/json_annotation.dart';

part 'transfer_order_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class TransferOrderModel {
  final String orderId;

  final String captainId;

  TransferOrderModel(this.orderId, this.captainId);

  factory TransferOrderModel.fromJson(Map<String, dynamic> json) =>
      _$TransferOrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransferOrderModelToJson(this);
}
