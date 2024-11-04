import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

part 'shipping_event.g.dart';

@JsonSerializable()
class ShippingEvent extends Equatable implements DtoBase<ShippingEvent> {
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
  final Extensions? extensions;
// isTemperatureOfTransportBetween0and2
  const ShippingEvent({
    required this.eventTime,
    required this.quantityList,
    required this.destinationList,
    required this.bizLocation,
    this.bizTransactionList,
    this.eventTimeZoneOffset = "+02:00",
    this.action = 'OBSERVE',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:shipping',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.kind = 'Event',
    this.eventType = 'ObjectEvent',
    this.sourceList = const [
      SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01'),
    ],
    this.extensions,
  });

  ShippingEvent.fromStakeholderId({
    required this.eventTime,
    required this.quantityList,
    required String stakeHolderId,
    this.bizTransactionList,
    this.eventTimeZoneOffset = "+02:00",
    this.action = 'OBSERVE',
    this.bizStep = 'urn:epcglobal:cbv:bizstep:shipping',
    this.disposition = 'urn:epcglobal:cbv:disp:active',
    this.kind = 'Event',
    this.eventType = 'ObjectEvent',
    this.sourceList = const [
      SourceList(source: 'urn:tilkal:platform:id:sgln:loc:port.01'),
    ],
    this.extensions,
  })  : bizLocation = 'urn:tilkal:platform:id:sgln:loc:$stakeHolderId',
        destinationList = [
          DestinationList(
              destination: 'urn:tilkal:platform:id:sgln:loc:$stakeHolderId')
        ];

  factory ShippingEvent.fromJson(Map<String, dynamic> json) {
    return _$ShippingEventFromJson(json);
  }

  @override
  Map<String, dynamic> toJson() => _$ShippingEventToJson(this);

  ShippingEvent copyWith({
    DateTime? eventTime,
    String? eventTimeZoneOffset,
    List<QuantityList>? quantityList,
    List<DestinationList>? destinationList,
    List<BizTransactionList>? bizTransactionList,
    Extensions? extensions,
    String? bizLocation,
  }) {
    return ShippingEvent(
      eventTime: eventTime ?? this.eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset ?? this.eventTimeZoneOffset,
      quantityList: quantityList ?? this.quantityList,
      destinationList: destinationList ?? this.destinationList,
      bizTransactionList: bizTransactionList ?? this.bizTransactionList,
      extensions: extensions ?? this.extensions,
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

  @override
  ShippingEvent fromJson(Map<String, dynamic> json) =>
      _$ShippingEventFromJson(json);
}
