import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:humhum_admin/misc/date_time_formatter.dart';
import 'package:humhum_admin/misc/lat_lng_json_converter.dart';
import 'package:humhum_admin/models/api/captains/company_info.dart';
import 'package:json_annotation/json_annotation.dart';

part 'captain_info.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
@LatLngConverter()
@DateTimeConverter.forLocalTime()
class CaptainInfo {
  String id;

  CompanyInfo? company;

  List<String> currentOrders;

  String name;

  String mobileNumber;

  double rating;

  String profilePhoto;

  LatLng? location;

  DateTime? lastLocationUpdate;

  bool hasSalary;

  CaptainInfo(
    this.id,
    this.company,
    this.currentOrders,
    this.name,
    this.mobileNumber,
    this.rating,
    this.profilePhoto,
    this.location,
    this.lastLocationUpdate,
    this.hasSalary,
  );

  factory CaptainInfo.fromJson(Map<String, dynamic> json) => _$CaptainInfoFromJson(json);

  Map<String, dynamic> toJson() => _$CaptainInfoToJson(this);

  @override
  String toString() {
    return "$name - $mobileNumber";
  }

  @override
  bool operator ==(Object other) {
    if (other is CaptainInfo) {
      return id == other.id;
    } else {
      return false;
    }
  }

  @override
  int get hashCode => id.hashCode;
}
