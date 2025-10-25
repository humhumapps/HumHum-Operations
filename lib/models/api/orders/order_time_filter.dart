import 'package:json_annotation/json_annotation.dart';

enum OrderTimeFilter {
  @JsonValue(0)
  all,
  @JsonValue(1)
  fifteenMinutes,
  @JsonValue(2)
  thirteenMinutes,
  @JsonValue(3)
  fortyFiveMinutes,
  @JsonValue(4)
  oneHour,
  @JsonValue(5)
  twoHours,
  @JsonValue(6)
  threeHours,
  @JsonValue(7)
  sixHours,
  @JsonValue(8)
  twentyFourHours,
}
