import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/enums/enums.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'biz_transaction.g.dart';

@JsonSerializable()
class BizTransaction extends Equatable implements DtoBase<BizTransaction> {
  final String id;
  final String kind;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final String type;
  final String? bizLocation;
  final List<QuantityList>? quantityList;
  final List<SourceList> sourceList;
  final List<DestinationList> destinationList;
  final List<String>? activityList;
  final Map<String, List<dynamic>>? attributes;

  const BizTransaction(
      {required this.eventTime,
      required this.quantityList,
      required this.id,
      required this.type,
      required this.destinationList,
      this.activityList,
      this.eventTimeZoneOffset = "+02:00",
      this.bizLocation =
          'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86',
      this.kind = 'Biztransaction',
      this.sourceList = const [
        SourceList(
            source:
                'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86'),
      ],
      this.attributes});

  BizTransaction.fromBizType({
    required this.eventTime,
    required this.quantityList,
    required this.id,
    required BizTransactionType bizType,
    required String stakeHolderId,
    this.eventTimeZoneOffset = "+02:00",
    this.bizLocation =
        'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86',
    this.kind = 'Biztransaction',
    this.sourceList = const [
      SourceList(
          source:
              'urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86'),
    ],
    this.attributes,
  })  : type = "urn:tilkal:platform:btt:${bizType.value}",
        activityList = ["urn:tilkal:platform:activity:${bizType.value}"],
        destinationList = [
          DestinationList(
              destination:
                  'urn:tilkal:platform:id:sgln:loc:smartwater-customer.$stakeHolderId')
        ];

  factory BizTransaction.fromJson(Map<String, dynamic> json) {
    return _$BizTransactionFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$BizTransactionToJson(this);

  BizTransaction copyWith({
    String? id,
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    String? type,
    List<String>? activityList,
    List<DestinationList>? destinationList,
    Map<String, List<dynamic>>? attributes,
  }) {
    return BizTransaction(
      id: id ?? this.id,
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      quantityList: quantityList ?? this.quantityList,
      type: type ?? this.type,
      activityList: activityList ?? this.activityList,
      destinationList: destinationList ?? this.destinationList,
      attributes: attributes ?? this.attributes,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      id,
      kind,
      eventTime,
      eventTimeZoneOffset,
      quantityList,
      type,
      bizLocation,
      sourceList,
      destinationList,
      activityList,
      attributes,
    ];
  }

  @override
  BizTransaction fromJson(Map<String, dynamic> json) =>
      _$BizTransactionFromJson(json);
}
