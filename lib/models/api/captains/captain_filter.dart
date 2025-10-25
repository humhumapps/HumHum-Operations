import 'package:json_annotation/json_annotation.dart';

enum CaptainFilter {
  @JsonValue(0)
  all,
  @JsonValue(1)
  companiesCaptains,
  @JsonValue(2)
  hasSalary,
  @JsonValue(3)
  hasNoSalary
}
