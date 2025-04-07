import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class PackingEvent extends Equatable {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<String>? epcList;
  final String? parentID;
  final List<String>? childEPCs;
  final String action;
  final String bizStep;
  final String bizLocation;
  final Extensions? extensions;
  final List<SourceList>? sourceList;
  final List<DestinationList>? destinationList;

  const PackingEvent({
    required this.eventTime,
    required this.bizLocation,
    this.epcList,
    this.parentID,
    this.childEPCs,
    this.kind = 'Event',
    this.eventTimeZoneOffset = "+02:00",
    this.eventType = 'ObjectEvent',
    this.action = 'ADD',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:commissioning',
    this.extensions = const Extensions(comments: ["sewing"]),
    this.sourceList,
    this.destinationList,
  });

  PackingEvent.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        epcList = (json['epcList'] as List<String>),
        parentID = (json['parentID'] as String),
        childEPCs = (json['epcList'] as List<String>),
        kind = json['kind'] as String? ?? 'Event',
        eventTimeZoneOffset =
            json['eventTimeZoneOffset'] as String? ?? "+02:00",
        eventType = json['eventType'] as String? ?? 'ObjectEvent',
        action = json['action'] as String? ?? 'ADD',
        bizStep =
            json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:receiving',
        bizLocation = json['bizLocation'] as String? ??
            'urn:tilkal:platform:id:sgln:loc:port.01',
        extensions = json['extensions'] == null
            ? const Extensions(comments: ["receiving_at_port"])
            : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
        sourceList = (json['sourceList'] as List<dynamic>?)
            ?.map((e) => SourceList.fromJson(e))
            .toList(),
        destinationList = (json['destinationList'] as List<dynamic>?)
            ?.map((e) => DestinationList.fromJson(e))
            .toList();

  PackingEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<String>? epcList,
    String? bizLocation,
  }) {
    return PackingEvent(
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      epcList: epcList ?? this.epcList,
      bizLocation: bizLocation ?? this.bizLocation,
    );
  }

  static PackingEvent getShippingEvent(
      DateTime? eventTime, List<String>? ids, String location) {
    return PackingEvent(
      eventTime: eventTime,
      epcList: ids,
      bizStep: "urn:epcglobal:cbv:bizstep:shipping",
      action: "OBSERVE",
      extensions: null,
      bizLocation: "urn:tilkal:platform:id:sgln:loc:$location",
      sourceList: [
        SourceList(
          type: "urn:epcglobal:cbv:sdt:owning_party",
          source: "urn:tilkal:platform:id:sgln:loc:$location",
        )
      ],
      destinationList: [
        DestinationList(
          type: "urn:epcglobal:cbv:sdt:owning_party",
          destination: "urn:tilkal:platform:id:sgln:loc:$location",
        )
      ],
    );
  }

  static PackingEvent getReceivingEvent(
      DateTime? eventTime, String sscc, String location) {
    return PackingEvent(
      eventTime: eventTime,
      epcList: [sscc],
      bizStep: "urn:epcglobal:cbv:bizstep:receiving",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:$location",
      action: "OBSERVE",
      extensions: null,
      sourceList: [
        SourceList(
          type: "urn:epcglobal:cbv:sdt:owning_party",
          source: "urn:tilkal:platform:id:sgln:loc:$location",
        )
      ],
      destinationList: [
        DestinationList(
          type: "urn:epcglobal:cbv:sdt:owning_party",
          destination: "urn:tilkal:platform:id:sgln:loc:$location",
        )
      ],
    );
  }

  Map<String, dynamic> toJson() => {
        'kind': kind,
        'eventType': eventType,
        if (eventTime != null) 'eventTime': eventTime?.toIso8601String(),
        if (eventTimeZoneOffset != null)
          'eventTimeZoneOffset': eventTimeZoneOffset,
        if (epcList != null) 'epcList': epcList,
        if (parentID != null) 'parentID': parentID,
        if (childEPCs != null) 'childEPCs': childEPCs,
        'action': action,
        'bizStep': bizStep,
        'bizLocation': bizLocation,
        if (extensions != null) 'extensions': extensions?.toJson(),
        if (sourceList != null)
          'sourceList': sourceList?.map((e) => e.toJson()).toList(),
        if (destinationList != null)
          'destinationList': destinationList?.map((e) => e.toJson()).toList(),
      };

  @override
  bool get stringify => true;

  @override
  List<Object?> get props {
    return [
      kind,
      eventType,
      eventTime,
      eventTimeZoneOffset,
      action,
      bizStep,
      bizLocation,
    ];
  }
}
