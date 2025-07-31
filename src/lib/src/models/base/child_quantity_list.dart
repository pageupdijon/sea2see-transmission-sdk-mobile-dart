import 'package:equatable/equatable.dart';

class ChildQuantityList extends Equatable {
  final String? epcClass;
  final double? quantity;

  const ChildQuantityList({
    this.epcClass,
    this.quantity,
  });

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [epcClass, quantity];

  ChildQuantityList.fromJson(Map<String, dynamic> json)
      : epcClass = json['epcClass'] as String?,
        quantity = (json['quantity'] as num?)?.toDouble();

  Map<String, dynamic> toJson() => {
        'epcClass': epcClass,
        if (quantity != null) 'quantity': quantity,
      };

  ChildQuantityList copyWith({
    String? epcClass,
    double? quantity,
  }) {
    return ChildQuantityList(
      epcClass: epcClass ?? this.epcClass,
      quantity: quantity ?? this.quantity,
    );
  }
}