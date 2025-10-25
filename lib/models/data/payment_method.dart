import 'package:json_annotation/json_annotation.dart';

enum PaymentMethod {
  @JsonValue(0)
  cash,
  @JsonValue(1)
  stcPay,
  @JsonValue(2)
  applePay,
  @JsonValue(3)
  mada,
  @JsonValue(4)
  visa,
  @JsonValue(5)
  mastercard,
  @JsonValue(6)
  creditCard
}
