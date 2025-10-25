import 'package:humhum_admin/misc/lat_lng_json_converter.dart';
import 'package:humhum_admin/models/api/account/user_profile.dart';
import 'package:humhum_admin/models/api/orders/defined_location.dart';
import 'package:humhum_admin/models/data/cart_product.dart';
import 'package:humhum_admin/models/data/coupon.dart';
import 'package:humhum_admin/models/data/order_status.dart';
import 'package:humhum_admin/models/data/payment_method.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order_details.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@LatLngConverter()
class OrderDetails {
  String id;

  String clientId;

  UserProfile client;

  String? captainId;

  String? storeId;

  UserProfile captain;

  String serialNumber;

  String products;

  List<CartProduct> cart;

  String note;

  double productsPrice;

  double? vatValue;

  double deliveryPrice;

  double captainPayment;

  Coupon coupon;

  double? wallet;

  double netAmount;

  int distance;

  String route;

  DefinedLocation pickUpLocation;

  DefinedLocation dropOffLocation;

  DateTime startTime;

  DateTime? confirmationTime;

  DateTime? acceptanceTime;

  DateTime? pickUpTime;

  DateTime? dropOffTime;

  OrderStatus orderStatus;

  PaymentMethod? paymentMethod;

  OrderDetails(
      this.id,
      this.clientId,
      this.client,
      this.captainId,
      this.storeId,
      this.captain,
      this.serialNumber,
      this.products,
      this.cart,
      this.note,
      this.productsPrice,
      this.vatValue,
      this.deliveryPrice,
      this.captainPayment,
      this.coupon,
      this.wallet,
      this.netAmount,
      this.distance,
      this.route,
      this.pickUpLocation,
      this.dropOffLocation,
      this.startTime,
      this.confirmationTime,
      this.acceptanceTime,
      this.pickUpTime,
      this.dropOffTime,
      this.orderStatus,
      this.paymentMethod);

  factory OrderDetails.fromJson(Map<String, dynamic> json) => _$OrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
}
