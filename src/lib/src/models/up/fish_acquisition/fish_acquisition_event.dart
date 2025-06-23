import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/base/base.dart';

class FishAcquisitionEvent extends Equatable {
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
  final List<QuantityList>? quantityList;
  final List<String>? epcList;
  final Map<String, String>? extensions;
  final Map<String, String>? attributes;
  final List<SourceItem>? sourceList;
  final List<DestinationItem>? destinationList;

  const FishAcquisitionEvent({
    required this.eventTime,
    this.kind = 'Event',
    this.eventID,
    this.id,
    this.eventType = 'ObjectEvent',
    this.type,
    this.eventTimeZoneOffset = "+02:00",
    this.bizLocation,
    this.readPoint,
    this.bizStep = "urn:epcglobal:cbv:bizstep:commissioning",
    this.disposition = "urn:epcglobal:cbv:disp:active",
    this.action = "OBSERVE",
    this.quantityList,
    this.epcList,
    this.extensions = const {"comments": "harvest"},
    this.attributes,
    this.sourceList,
    this.destinationList,
  });

  factory FishAcquisitionEvent.commissioningHarvest({
    required DateTime eventTime,
    required String fishingVesselId,
    required String faoCatchArea,
    required String speciesAndCertificate,
    required String fishingCountry,
  }) {
    return FishAcquisitionEvent(
      eventTime: eventTime,
      eventID: "urn:tilkal:platform:event:${DateTime.now().millisecondsSinceEpoch}",
      bizLocation: fishingVesselId,
      readPoint: faoCatchArea,
      quantityList: [
        QuantityList(epcClass: speciesAndCertificate)
      ],
      attributes: {
        "urn:tilkal:platform:mda#fishingCountry": fishingCountry
      }
    );
  }

  factory FishAcquisitionEvent.receiving({
    required DateTime eventTime,
    required String factoryId,
    required String fishingVesselId,
    required String speciesAndBatchNumber,
    required double estimatedWeight,
    required String conservationMode,
  }) {
    return FishAcquisitionEvent(
      eventTime: eventTime,
      bizStep: "urn:epcglobal:cbv:bizstep:receiving",
      bizLocation: factoryId,
      epcList: [speciesAndBatchNumber],
      sourceList: [SourceItem(source: fishingVesselId)],
      destinationList: [DestinationItem(destination: factoryId)],
      quantityList: [
        QuantityList(
          epcClass: speciesAndBatchNumber,
          quantity: estimatedWeight,
          uom: "KGM"
        )
      ],
      attributes: {
        "urn:tilkal:platform:mda#conservationMode": conservationMode
      },
      extensions: null,
    );
  }

  factory FishAcquisitionEvent.certificate({
    required String certificateId,
    required String certificateType,
    required DateTime eventTime,
    required String batchNumber,
    List<Attachment>? attachments,
  }) {
    final attributes = <String, String>{
      "urn:tilkal:platform:mda#certificateType": certificateType,
      if (attachments != null && attachments.isNotEmpty)
        "urn:tilkal:platform:mda#attachment": attachments.map((a) => a.toJson()).toList().toString(),
    };
    return FishAcquisitionEvent(
      kind: "Biztransaction",
      id: certificateId,
      type: "CERTIFICATE",
      eventTime: eventTime,
      disposition: "None",
      epcList: [batchNumber],
      attributes: attributes,
      bizStep: null,
      bizLocation: null,
      readPoint: null,
      action: null,
      extensions: null,
    );
  }

  FishAcquisitionEvent.fromJson(Map<String, dynamic> json)
      : kind = json['kind'] as String,
        eventID = json['eventID'] as String?,
        id = json['id'] as String?,
        eventType = json['eventType'] as String?,
        type = json['type'] as String?,
        eventTime = json['eventTime'] == null
            ? null
            : DateTime.parse(json['eventTime'] as String),
        eventTimeZoneOffset = json['eventTimeZoneOffset'] as String? ?? "+02:00",
        bizLocation = json['bizLocation'] as String?,
        readPoint = json['readPoint'] as String?,
        bizStep = json['bizStep'] as String?,
        disposition = json['disposition'] as String?,
        action = json['action'] as String?,
        quantityList = json['quantityList'] == null
            ? null
            : (json['quantityList'] as List<dynamic>)
                .map((e) => QuantityList.fromJson(e as Map<String, dynamic>))
                .toList(),
        epcList = json['epcList'] == null
            ? null
            : (json['epcList'] as List<dynamic>).map((e) => e as String).toList(),
        extensions = (json['extensions'] as Map<String, dynamic>?)
            ?.map((key, value) => MapEntry(key, value.toString())),
        attributes = (json['attributes'] as Map<String, dynamic>?)
            ?.map((key, value) => MapEntry(key, value.toString())),
        sourceList = json['sourceList'] == null
            ? null
            : (json['sourceList'] as List<dynamic>)
                .map((e) => SourceItem.fromJson(e as Map<String, dynamic>))
                .toList(),
        destinationList = json['destinationList'] == null
            ? null
            : (json['destinationList'] as List<dynamic>)
                .map((e) => DestinationItem.fromJson(e as Map<String, dynamic>))
                .toList();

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
    if (quantityList != null) json['quantityList'] = quantityList!.map((e) => e.toJson()).toList();
    if (epcList != null) json['epcList'] = epcList;
    if (extensions != null) json['extensions'] = extensions;
    if (attributes != null) json['attributes'] = attributes;
    if (sourceList != null) json['sourceList'] = sourceList!.map((e) => e.toJson()).toList();
    if (destinationList != null) json['destinationList'] = destinationList!.map((e) => e.toJson()).toList();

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
        quantityList,
        epcList,
        extensions,
        attributes,
        sourceList,
        destinationList,
      ];
}

class SourceItem {
  final String source;
  
  SourceItem({required this.source});
  
  factory SourceItem.fromJson(Map<String, dynamic> json) {
    return SourceItem(source: json['source'] as String);
  }
  
  Map<String, dynamic> toJson() => {'source': source};
}

class DestinationItem {
  final String destination;
  
  DestinationItem({required this.destination});
  
  factory DestinationItem.fromJson(Map<String, dynamic> json) {
    return DestinationItem(destination: json['destination'] as String);
  }
  
  Map<String, dynamic> toJson() => {'destination': destination};
}