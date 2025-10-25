import 'package:json_annotation/json_annotation.dart';

part 'company_info.g.dart';

@JsonSerializable(fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true)
class CompanyInfo {
  String id;

  String name;

  CompanyInfo(this.id, this.name);

  factory CompanyInfo.fromJson(Map<String, dynamic> json) => _$CompanyInfoFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyInfoToJson(this);
}
