import 'package:json_annotation/json_annotation.dart';

class DateTimeConverter implements JsonConverter<DateTime, String> {
  final bool convertToUtc;

  const DateTimeConverter() : convertToUtc = true;

  const DateTimeConverter.forLocalTime() : convertToUtc = false;

  @override
  DateTime fromJson(String json) {
    final dateTime = DateTime.parse(json);

    return convertToUtc ? dateTime.toUtc() : dateTime;
  }

  @override
  String toJson(DateTime dateTime) {
    return (convertToUtc ? dateTime.toUtc() : dateTime).toIso8601String();
  }
}
