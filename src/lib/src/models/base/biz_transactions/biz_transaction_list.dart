import 'package:equatable/equatable.dart';

class BizTransactionList extends Equatable {
  final String? type;
  final String? bizTransaction;

  const BizTransactionList({this.type, this.bizTransaction});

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

  BizTransactionList.fromJson(Map<String, dynamic> json)
      : type = json['type'] as String?,
        bizTransaction = json['bizTransaction'] as String?;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'type': type,
        'bizTransaction': bizTransaction,
      };
}
