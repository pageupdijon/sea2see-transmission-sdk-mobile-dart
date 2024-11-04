import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'fishing_event.g.dart';

@JsonSerializable()
class FishingEvent extends Equatable implements DtoBase<FishingEvent> {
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

  const FishingEvent({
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

  factory FishingEvent.fromJson(Map<String, dynamic> json) {
    return _$FishingEventFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$FishingEventToJson(this);

  FishingEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    String? bizLocation,
    String? readPoint,
    Extensions? extensions,
  }) {
    return FishingEvent(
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

  @override
  FishingEvent fromJson(Map<String, dynamic> json) =>
      _$FishingEventFromJson(json);
}
