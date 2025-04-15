import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class AuctionEvent extends Equatable {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<QuantityList>? quantityList;
  final String action;
  final String bizStep;
  final String disposition;
  final String? bizLocation;
  final String? readPoint;
  final Extensions? extensions;

  const AuctionEvent({
    required this.eventTime,
    required this.quantityList,
    required this.bizLocation,
    required this.readPoint,
    required this.extensions,
    this.eventTimeZoneOffset = "+02:00",
    this.bizStep = 'urn:epcglobal:cbv:bizstep:commissioning',
    this.action = 'ADD',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.eventType = 'ObjectEvent',
    this.kind = 'Event',
  });

  AuctionEvent.fromJson(Map<String, dynamic> json)
      : eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        quantityList = (json['quantityList'] as List<dynamic>?)
            ?.map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
            .toList(),
        bizLocation = json['bizLocation'] as String?,
        readPoint = json['readPoint'] as String?,
        extensions = json['extensions'] == null
            ? null
            : Extensions.fromJson(json['extensions'] as Map<String, dynamic>),
        eventTimeZoneOffset =
            json['eventTimeZoneOffset'] as String? ?? "+02:00",
        bizStep = json['bizStep'] as String? ??
            'urn:epcglobal:cbv:bizstep:commissioning',
        action = json['action'] as String? ?? 'ADD',
        disposition =
            json['disposition'] as String? ?? 'urn:epcglobal:cbv:disp:active',
        eventType = json['eventType'] as String? ?? 'ObjectEvent',
        kind = json['kind'] as String? ?? 'Event';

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
        'readPoint': readPoint,
        'extensions': extensions,
        //TODO : Extension -> Comment -> Auction
      };

  AuctionEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    String? bizLocation,
    String? readPoint,
    Extensions? extensions,
  }) {
    return AuctionEvent(
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      quantityList: quantityList ?? this.quantityList,
      bizLocation: bizLocation ?? this.bizLocation,
      readPoint: readPoint ?? this.readPoint,
      extensions: extensions ?? this.extensions,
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
      readPoint,
      extensions,
    ];
  }
}
