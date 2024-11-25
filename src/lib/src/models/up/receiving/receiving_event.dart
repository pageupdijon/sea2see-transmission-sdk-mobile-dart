import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class ReceivingEvent extends Equatable {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<QuantityList>? quantityList;
  final String action;
  final String bizStep;
  final String disposition;
  final String bizLocation;
  final List<SourceList> sourceList;
  final List<DestinationList>? destinationList;
  final List<BizTransactionList>? bizTransactionList;
  final Extensions extensions;

  const ReceivingEvent({
    required this.eventTime,
    required this.quantityList,
    required this.destinationList,
    required this.bizLocation,
    this.bizTransactionList,
    this.eventTimeZoneOffset = "+02:00",
    this.action = 'OBSERVE',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:receiving',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.kind = 'Event',
    this.eventType = 'ObjectEvent',
    this.extensions = const Extensions(comments: ["receiving_by_buyer"]),
    this.sourceList = const [
      SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01'),
    ],
  });

  ReceivingEvent.fromStakeholderId({
    required this.eventTime,
    required this.quantityList,
    required String stakeHolderId,
    this.bizTransactionList,
    this.eventTimeZoneOffset = "+02:00",
    this.action = 'OBSERVE',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:receiving',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.kind = 'Event',
    this.eventType = 'ObjectEvent',
    this.extensions = const Extensions(comments: ["receiving_by_buyer"]),
    this.sourceList = const [
      SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01'),
    ],
  })  : bizLocation = 'urn:tilkal:platform:id:sgln:loc:$stakeHolderId',
        destinationList = [
          DestinationList(
              destination: 'urn:tilkal:platform:id:sgln:loc:$stakeHolderId')
        ];

  ReceivingEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    List<DestinationList>? destinationList,
    List<BizTransactionList>? bizTransactionList,
    String? bizLocation,
  }) {
    return ReceivingEvent(
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      quantityList: quantityList ?? this.quantityList,
      destinationList: destinationList ?? this.destinationList,
      bizTransactionList: bizTransactionList ?? this.bizTransactionList,
      bizLocation: bizLocation ?? this.bizLocation,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      kind,
      eventType,
      eventTime,
      eventTimeZoneOffset,
      quantityList,
      action,
      bizStep,
      disposition,
      bizLocation,
      sourceList,
      destinationList,
      bizTransactionList,
    ];
  }

  ReceivingEvent.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        destinationList = (json['destinationList'] as List<dynamic>?)
            ?.map((e) => DestinationList.fromJson(e as Map<String, dynamic>))
            .toList(),
        bizLocation = json['bizLocation'] as String,
        bizTransactionList = (json['bizTransactionList'] as List<dynamic>?)
            ?.map((e) => BizTransactionList.fromJson(e as Map<String, dynamic>))
            .toList(),
        eventTimeZoneOffset =
            json['eventTimeZoneOffset'] as String? ?? "+02:00",
        action = json['action'] as String? ?? 'OBSERVE',
        bizStep =
            json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:receiving',
        disposition =
            json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
        kind = json['kind'] as String? ?? 'Event',
        eventType = json['eventType'] as String? ?? 'ObjectEvent',
        extensions = json['extensions'] == null
            ? const Extensions(comments: ["receiving_by_buyer"])
            : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
        sourceList = (json['sourceList'] as List<dynamic>?)
                ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [
              SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01')
            ];

  Map<String, dynamic> toJson() => <String, dynamic>{
        'kind': kind,
        'eventType': eventType,
        'eventTime': eventTime?.toIso8601String(),
        'eventTimeZoneOffset': eventTimeZoneOffset,
        'quantityList': quantityList,
        'action': action,
        'bizStep': bizStep,
        'disposition': disposition,
        'bizLocation': bizLocation,
        'sourceList': sourceList,
        'destinationList': destinationList,
        'bizTransactionList': bizTransactionList,
        'extensions': extensions,
      };
}
