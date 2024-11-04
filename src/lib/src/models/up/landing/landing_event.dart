import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'landing_event.g.dart';

@JsonSerializable()
class LandingEvent extends Equatable implements DtoBase<LandingEvent> {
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
  final List<DestinationList> destinationList;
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

  factory LandingEvent.fromJson(Map<String, dynamic> json) {
    return _$LandingEventFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$LandingEventToJson(this);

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

  @override
  LandingEvent fromJson(Map<String, dynamic> json) =>
      _$LandingEventFromJson(json);
}
