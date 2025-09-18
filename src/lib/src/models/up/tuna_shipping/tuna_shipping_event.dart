import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/src/models/models.dart';

class TunaShippingEvent extends Equatable {
  final String kind;
  final String? eventID;
  final String? id;
  final String? eventType;
  final String? type;
  final DateTime? eventTime;
  final String eventTimeZoneOffset;
  final String? bizLocation;
  final String? readPoint;
  final String? bizStep;
  final String? disposition;
  final String? action;
  final List<String>? sourceList;
  final List<String>? destinationList;
  final List<SourceItem>? sourceItemList;
  final List<DestinationItem>? destinationItemList;
  final List<String>? epcList;
  final Map<String, dynamic>? attributes;

  const TunaShippingEvent({
    required this.kind,
    this.eventID,
    this.id,
    this.eventType,
    this.type,
    required this.eventTime,
    this.eventTimeZoneOffset = "+02:00",
    this.bizLocation,
    this.readPoint,
    this.bizStep,
    this.disposition,
    this.action,
    this.sourceList,
    this.destinationList,
    this.sourceItemList,
    this.destinationItemList,
    this.epcList,
    this.attributes,
  });

  /// Factory pour événement Shipping
  factory TunaShippingEvent.shipping({
    required String eventID,
    required DateTime eventTime,
    required String transporterId,
    required String transporterVesselId,
    required String portOfLoadingId,
    required String portOfDischargeId,
    required List<String> containerIds,
    required String processedProductRowId
  }) {
    return TunaShippingEvent(
      kind: "Event",
      eventID: eventID,
      eventType: "ObjectEvent",
      eventTime: eventTime,
      bizLocation: transporterId,
      readPoint: transporterVesselId,
      bizStep: "urn:epcglobal:cbv:bizstep:shipping",
      disposition: "urn:epcglobal:cbv:disp:active",
      action: "OBSERVE",
      sourceList: [portOfLoadingId],
      destinationList: [portOfDischargeId],
      epcList: containerIds.map((e) => "urn:epc:id:sscc:${processedProductRowId.split(".").first.split(":").last}.$e").toList(),
    );
  }

  /// Factory pour événement Transporting
  factory TunaShippingEvent.transporting({
    required String eventID,
    required DateTime eventTime,
    required String transporterId,
    required String transporterVesselId,
    required String portOfLoadingId,
    required String portOfDischargeId,
    required List<String> containerIds,
    required String processedProductRowId
  }) {
    return TunaShippingEvent(
      kind: "Event",
      eventID: eventID,
      eventType: "ObjectEvent",
      eventTime: eventTime,
      bizLocation: transporterId,
      readPoint: transporterVesselId,
      bizStep: "urn:epcglobal:cbv:bizstep:transporting",
      disposition: "urn:epcglobal:cbv:disp:in_transit",
      action: "OBSERVE",
      sourceList: [portOfLoadingId],
      destinationList: [portOfDischargeId],
      epcList: containerIds.map((e) => "urn:epc:id:sscc:${processedProductRowId.split(".").first.split(":").last}.$e").toList(),
    );
  }

  /// Factory pour événement Receiving
  factory TunaShippingEvent.receiving({
    required String eventID,
    required DateTime eventTime,
    required String transporterId,
    required String transporterVesselId,
    required String portOfLoadingId,
    required String portOfDischargeId,
    required List<String> containerIds,
    required String processedProductRowId
  }) {
    return TunaShippingEvent(
      kind: "Event",
      eventID: eventID,
      eventType: "ObjectEvent",
      eventTime: eventTime,
      bizLocation: transporterId,
      readPoint: transporterVesselId,
      bizStep: "urn:epcglobal:cbv:bizstep:receiving",
      disposition: "urn:epcglobal:cbv:disp:active",
      action: "OBSERVE",
      sourceList: [portOfLoadingId],
      destinationList: [portOfDischargeId],
      epcList: containerIds.map((e) => "urn:epc:id:sscc:${processedProductRowId.split(".").first.split(":").last}.$e").toList(),
    );
  }

  /// Factory pour Bill of Lading
  factory TunaShippingEvent.billOfLading({
    required String billOfLadingId,
    required DateTime eventTime,
    required String transporterId,
    required List<String> containerIds,
    List<Attachment>? attachments,
    required String processedProductRowId
  }) {
    final attributes = <String, dynamic>{};
    if (attachments != null && attachments.isNotEmpty) {
      attributes["urn:tilkal:platform:mda#attachment"] = 
          attachments.map((a) => a.toJson()).toList();
    }

    return TunaShippingEvent(
      kind: "Biztransaction",
      id: "urn:tilkal:platform:bol:LADING.$billOfLadingId",
      type: "BILL OF LADING",
      eventTime: eventTime,
      bizLocation: transporterId,
      disposition: "WAITING",
      sourceItemList: [SourceItem(source: transporterId)],
      destinationItemList: [DestinationItem(destination: "urn:tilkal:platform:id:sgln:loc:diversomare.diversomare")],
      epcList: containerIds.map((e) => "urn:epc:id:sscc:${processedProductRowId.split(".").first.split(":").last}.$e").toList(),
      attributes: attributes.isEmpty ? null : attributes,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{
      'kind': kind,
      'eventTime': eventTime?.toIso8601String(),
      'eventTimeZoneOffset': eventTimeZoneOffset,
    };

    if (eventID != null) json['eventID'] = eventID;
    if (id != null) json['id'] = id;
    if (eventType != null) json['eventType'] = eventType;
    if (type != null) json['type'] = type;
    if (bizLocation != null) json['bizLocation'] = bizLocation;
    if (readPoint != null) json['readPoint'] = readPoint;
    if (bizStep != null) json['bizStep'] = bizStep;
    if (disposition != null) json['disposition'] = disposition;
    if (action != null) json['action'] = action;
    if (sourceList != null) json['sourceList'] = sourceList;
    if (destinationList != null) json['destinationList'] = destinationList;
    if (sourceItemList != null) json['sourceList'] = sourceItemList!.map((e) => e.toJson()).toList();
    if (destinationItemList != null) json['destinationList'] = destinationItemList!.map((e) => e.toJson()).toList();
    if (epcList != null) json['epcList'] = epcList;
    if (attributes != null) json['attributes'] = attributes;

    return json;
  }

  @override
  List<Object?> get props => [
        kind,
        eventID,
        id,
        eventType,
        type,
        eventTime,
        eventTimeZoneOffset,
        bizLocation,
        readPoint,
        bizStep,
        disposition,
        action,
        sourceList,
        destinationList,
        sourceItemList,
        destinationItemList,
        epcList,
        attributes,
      ];
}