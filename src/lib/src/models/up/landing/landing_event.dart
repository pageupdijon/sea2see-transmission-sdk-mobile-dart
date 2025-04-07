import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class LandingEvent extends Equatable {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<QuantityList>? quantityList;
  final String action;
  final String bizStep;
  final String disposition;
  final String bizLocation;
  final List<SourceList>? sourceList;
  final List<DestinationList>? destinationList;
  final Extensions extensions;

  const LandingEvent({
    required this.eventTime,
    required this.quantityList,
    required this.sourceList, // "urn:epcglobal:cbv:sdt:owning_party"
    this.kind = 'Event',
    this.eventTimeZoneOffset = "+02:00",
    this.eventType = 'ObjectEvent',
    this.action = 'ADD',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:receiving',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.bizLocation = 'urn:tilkal:platform:id:sgln:loc:port.01',
    this.destinationList = const [
      DestinationList(
        destination: 'urn:tilkal:platform:id:sgln:loc:port.01',
        type: 'urn:epcglobal:cbv:sdt:owning_party',
      ),
    ],
    this.extensions = const Extensions(comments: ["receiving_at_port"]),
  });

  LandingEvent.fromSourceList({
    required this.eventTime,
    required this.quantityList,
    required List<SourceList>? source,
    this.kind = 'Event',
    this.eventTimeZoneOffset = "+02:00",
    this.eventType = 'ObjectEvent',
    this.action = 'ADD',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:receiving',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.bizLocation = 'urn:tilkal:platform:id:sgln:loc:port.01',
    this.destinationList = const [
      DestinationList(
        destination: 'urn:tilkal:platform:id:sgln:loc:port.01',
        type: 'urn:epcglobal:cbv:sdt:owning_party',
      ),
    ],
    this.extensions = const Extensions(comments: ["receiving_at_port"]),
  }) : sourceList = source
            ?.map((e) => SourceList(
                source: e.source, type: "urn:epcglobal:cbv:sdt:owning_party"))
            .toList();

  LandingEvent.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        sourceList = (json['sourceList'] as List<dynamic>?)
            ?.map((e) => SourceList.fromJson(e as Map<String, dynamic>))
            .toList(),
        kind = json['kind'] as String? ?? 'Event',
        eventTimeZoneOffset =
            json['eventTimeZoneOffset'] as String? ?? "+02:00",
        eventType = json['eventType'] as String? ?? 'ObjectEvent',
        action = json['action'] as String? ?? 'ADD',
        bizStep =
            json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:receiving',
        disposition =
            json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
        bizLocation = json['bizLocation'] as String? ??
            'urn:tilkal:platform:id:sgln:loc:port.01',
        destinationList = (json['destinationList'] as List<dynamic>?)
                ?.map(
                    (e) => DestinationList.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [
              DestinationList(
                  destination: 'urn:tilkal:platform:id:sgln:loc:port.01',
                  type: 'urn:epcglobal:cbv:sdt:owning_party')
            ],
        extensions = json['extensions'] == null
            ? const Extensions(comments: ["receiving_at_port"])
            : Extensions.fromJson(json['extensions'] as Map<String, dynamic>);

  Map<String, dynamic> toJson() => {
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
        'extensions': extensions,
      };

  LandingEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    List<SourceList>? sourceList,
  }) {
    return LandingEvent(
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      quantityList: quantityList ?? this.quantityList,
      sourceList: sourceList ?? this.sourceList,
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
    ];
  }
}
