import 'package:json_annotation/json_annotation.dart';

part 'cart_product_addon_choice.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal,
    checked: false,
    explicitToJson: true,
    anyMap: true)
class CartProductAddonChoice {
  final String id;

  final String arabicName;

  final String englishName;

  bool isSelected;

  final bool isPaid;

  final double price;

  final bool activeByDefault;

  CartProductAddonChoice(this.id, this.arabicName, this.englishName,
      this.isSelected, this.isPaid, this.price, this.activeByDefault);

  factory CartProductAddonChoice.fromJson(Map<String, dynamic> json) =>
      _$CartProductAddonChoiceFromJson(json);

  Map<String, dynamic> toJson() => _$CartProductAddonChoiceToJson(this);
}
