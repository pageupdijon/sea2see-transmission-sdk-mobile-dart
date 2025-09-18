import 'package:equatable/equatable.dart';

class ChildEPCs extends Equatable {
  final String epcClass;

  const ChildEPCs({
    required this.epcClass,
  });

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [epcClass];

  const ChildEPCs.fromJson(dynamic json) : epcClass = json as String;

  String toJson() => epcClass;

  ChildEPCs copyWith({
    String? epcClass,
  }) {
    return ChildEPCs(
      epcClass: epcClass ?? this.epcClass,
    );
  }
}