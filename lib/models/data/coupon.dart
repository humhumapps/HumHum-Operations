import 'package:humhum_admin/models/data/amount_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'coupon.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class Coupon {
  final String couponId;

  final String serialNumber;

  final double amount;

  final AmountType amountType;

  final double totalValue;

  final bool isCashback;

  Coupon(this.couponId, this.serialNumber, this.amount, this.amountType,
      this.totalValue, this.isCashback);

  factory Coupon.fromJson(Map<String, dynamic> json) => _$CouponFromJson(json);

  Map<String, dynamic> toJson() => _$CouponToJson(this);
}
