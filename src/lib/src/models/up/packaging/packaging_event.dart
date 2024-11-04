import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'packaging_event.g.dart';

@JsonSerializable()
class PackagingEvent extends Equatable implements DtoBase<PackagingEvent> {
  final String kind;
  final String eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final List<Map<String, String>>? inputQuantityList;
  final List<QuantityList>? outputQuantityList;
  final String bizStep;
  final String bizLocation;
  final Extensions extensions;

  const PackagingEvent({
    required this.eventTime,
    required this.inputQuantityList,
    required this.outputQuantityList,
    required this.extensions,
    this.kind = 'Event',
    this.eventType = 'TransformationEvent',
    this.eventTimeZoneOffset = "+02:00",
    this.bizStep = "urn:epcglobal:cbv:bizstep:commissioning",
    this.bizLocation =
        "urn:tilkal:platform:id:sgln:loc:smartwater-facility.23a26d9b-3f3c-44b3-9367-5499c7813d86",
  });

  @override
  PackagingEvent fromJson(Map<String, dynamic> json) {
    return _$PackagingEventFromJson(json);
  }

  @override
  List<Object?> get props => [
        kind,
        eventType,
        eventTime,
        eventTimeZoneOffset,
        inputQuantityList,
        outputQuantityList,
        bizStep,
        bizLocation,
        extensions,
      ];

  @override
  Map<String, dynamic> toJson() => _$PackagingEventToJson(this);
}
