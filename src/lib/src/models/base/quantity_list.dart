import 'package:equatable/equatable.dart';

class QuantityList extends Equatable {
  final String? epcClass;
  final double? quantity;
  final String uom;

  const QuantityList({
    this.epcClass,
    this.quantity,
    this.uom = 'KGM',
  });

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [epcClass, quantity, uom];

  QuantityList.fromJson(Map<String, dynamic> json)
      : epcClass = json['epcClass'] as String?,
        quantity = (json['quantity'] as num?)?.toDouble(),
        uom = json['uom'] as String? ?? 'KGM';

  Map<String, dynamic> toJson() => {
        'epcClass': epcClass,
        if (quantity != null) 'quantity': quantity,
        'uom': uom,
      };

  QuantityList copyWith({
    String? epcClass,
    double? quantity,
  }) {
    return QuantityList(
      epcClass: epcClass ?? this.epcClass,
      quantity: quantity ?? this.quantity,
    );
  }
}
