import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/child_quantity_list.dart';

class SaleEvent extends Equatable {
  final String kind;
  final String eventID;
  final String eventType;
  final DateTime eventTime;
  final String eventTimeZoneOffset;
  final String bizLocation;
  final String bizStep;
  final String disposition;
  final String action;
  final List<ChildQuantityList> childQuantityList;
  final String? parentID;
  final Map<String, dynamic>? extensions;
  final Map<String, dynamic>? attributes;

  const SaleEvent({
    this.kind = 'Event',
    required this.eventID,
    required this.eventType,
    required this.eventTime,
    required this.eventTimeZoneOffset,
    required this.bizLocation,
    required this.bizStep,
    required this.disposition,
    required this.action,
    required this.childQuantityList,
    this.parentID,
    this.extensions,
    this.attributes,
  });

  SaleEvent.fromJson(Map<String, dynamic> json)
      : kind = json['kind'] as String? ?? 'Event',
        eventID = json['eventID'] as String,
        eventType = json['eventType'] as String? ?? 'ObjectEvent',
        eventTime = DateTime.parse(json['eventTime'] as String),
        eventTimeZoneOffset = json['eventTimeZoneOffset'] as String? ?? "+02:00",
        bizLocation = json['bizLocation'] as String,
        bizStep = json['bizStep'] as String? ?? 'urn:epcglobal:cbv:bizstep:selling',
        disposition = json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:sold',
        action = json['action'] as String? ?? 'OBSERVE',
        childQuantityList = (json['childQuantityList'] as List<dynamic>)
            .map((e) => ChildQuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        parentID = json['parentID'] as String?,
        extensions = json['extensions'] == null
            ? null
            : Map<String, dynamic>.from(json['extensions']),
        attributes = json['attributes'] == null
            ? null
            : Map<String, dynamic>.from(json['attributes']);

  Map<String, dynamic> toJson() => <String, dynamic>{
    'kind': kind,
    'eventID': eventID,
    'eventType': eventType,
    'eventTime': eventTime.toIso8601String(),
    'eventTimeZoneOffset': eventTimeZoneOffset,
    'bizLocation': bizLocation,
    'bizStep': bizStep,
    'disposition': disposition,
    'action': action,
    'childQuantityList': childQuantityList.map((e) => e.toJson()).toList(),
    if (parentID != null) 'parentID': parentID,
    if (extensions != null) 'extensions': extensions,
    if (attributes != null) 'attributes': attributes,
  };

  SaleEvent copyWith({
    String? kind,
    String? eventID,
    String? eventType,
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    String? bizLocation,
    String? bizStep,
    String? disposition,
    String? action,
    List<ChildQuantityList>? childQuantityList,
    String? parentID,
    Map<String, dynamic>? extensions,
    Map<String, dynamic>? attributes,
  }) {
    return SaleEvent(
      kind: kind ?? this.kind,
      eventID: eventID ?? this.eventID,
      eventType: eventType ?? this.eventType,
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      bizLocation: bizLocation ?? this.bizLocation,
      bizStep: bizStep ?? this.bizStep,
      disposition: disposition ?? this.disposition,
      action: action ?? this.action,
      childQuantityList: childQuantityList ?? this.childQuantityList,
      parentID: parentID ?? this.parentID,
      extensions: extensions ?? this.extensions,
      attributes: attributes ?? this.attributes,
    );
  }

  @override
  List<Object?> get props => [
    kind,
    eventID,
    eventType,
    eventTime,
    eventTimeZoneOffset,
    bizLocation,
    bizStep,
    disposition,
    action,
    childQuantityList,
    parentID,
    extensions,
    attributes,
  ];
}