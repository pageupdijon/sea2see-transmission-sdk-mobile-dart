import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/dto_base.dart';

part 'biz_transaction_list.g.dart';

@JsonSerializable()
class BizTransactionList extends Equatable
    implements DtoBase<BizTransactionList> {
  final String? type;
  final String? bizTransaction;

  const BizTransactionList({this.type, this.bizTransaction});

  factory BizTransactionList.fromJson(Map<String, dynamic> json) {
    return _$BizTransactionListFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$BizTransactionListToJson(this);

  BizTransactionList copyWith({
    String? type,
    String? bizTransaction,
  }) {
    return BizTransactionList(
      type: type ?? this.type,
      bizTransaction: bizTransaction ?? this.bizTransaction,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [type, bizTransaction];

  @override
  BizTransactionList fromJson(Map<String, dynamic> json) =>
      _$BizTransactionListFromJson(json);
}
