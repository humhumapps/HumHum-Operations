import 'package:json_annotation/json_annotation.dart';

enum AmountType {
  @JsonValue(0)
  value,
  @JsonValue(1)
  percentage,
}
