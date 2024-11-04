import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/dto_base.dart';

part 'quantity_list.g.dart';

@JsonSerializable()
class QuantityList extends Equatable implements DtoBase<QuantityList> {
  final String? epcClass;
  final double? quantity;
  final String uom;

  const QuantityList({
    this.epcClass,
    this.quantity,
    this.uom = 'KGM',
  });

  factory QuantityList.fromJson(Map<String, dynamic> json) {
    return _$QuantityListFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$QuantityListToJson(this);

  QuantityList copyWith({
    String? epcClass,
    double? quantity,
  }) {
    return QuantityList(
      epcClass: epcClass ?? this.epcClass,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [epcClass, quantity, uom];

  @override
  QuantityList fromJson(Map<String, dynamic> json) =>
      _$QuantityListFromJson(json);
}
