import 'package:equatable/equatable.dart';

class PackingListEvent extends Equatable {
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
  final Map<String, String>? childQuantityList;
  final List<String>? childEPCs;
  final List<String>? epcList;
  final Map<String, dynamic>? extensions;
  final Map<String, dynamic>? attributes;
  final String? parentID;

  const PackingListEvent({
    required this.kind,
    this.eventID,
    this.id,
    this.eventType,
    this.type,
    this.eventTime,
    required this.eventTimeZoneOffset,
    this.bizLocation,
    this.readPoint,
    this.bizStep,
    this.disposition,
    this.action,
    this.childQuantityList,
    this.childEPCs,
    this.epcList,
    this.extensions,
    this.attributes,
    this.parentID,
  });

  factory PackingListEvent.certificate({
    required DateTime dateOfShipment,
    required String packingListNumber,
    // required List<String> batchNumbers,
    // required Map<String, String> batchQuantities,
    required String containerNumber,
    required String processedProductRowId 
  }) {
    return PackingListEvent(
      kind: "Biztransaction",
      id: "urn:tilkal:platform:certif:PACKINGLIST.$packingListNumber",
      type: "CERTIFICATE",
      eventTime: dateOfShipment,
      eventTimeZoneOffset: "+02:00",
      disposition: "WAITING",
      attributes: {
        "certificateType": "Packing list",
        "urn:tilkal:platform:mda#attachment": [
          {
            "id": "PACKINGLIST.$packingListNumber",
            "name": "PACKINGLIST.$packingListNumber.pdf",
            "type": "application/pdf",
          },
        ],
      },
      epcList: ["urn:epc:id:sscc:${processedProductRowId.split(':').last.split('.').first}.$containerNumber"],
    );
  }

  factory PackingListEvent.aggregationEvent({
    required String packingListNumber,
    required String containerNumber,
    required DateTime dateOfShipment,
    required String processedQuantity,
    required String processedProductRowId,
    required String rawFishBatchNumber,
    required String canFishBatchNumber
  }) {
    return PackingListEvent(
      kind: "Event",
      eventType: "AggregationEvent",
      eventTime: dateOfShipment,
      eventTimeZoneOffset: "+02:00",
      parentID:
          "urn:epc:id:sscc:${processedProductRowId.split(':').last.split('.').first}.$containerNumber",
      childEPCs: [
        "urn:epc:class:lgtin:${processedProductRowId.split(':').last.split('.').take(2).join('.')}.${canFishBatchNumber}"
      ],
      action: "ADD",
      bizStep: "urn:epcglobal:cbv:bizstep:packing",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {'kind': kind};

    if (eventID != null) json['eventID'] = eventID;
    if (id != null) json['id'] = id;
    if (eventType != null) json['eventType'] = eventType;
    if (type != null) json['type'] = type;
    if (eventTime != null) json['eventTime'] = eventTime!.toIso8601String();
    json['eventTimeZoneOffset'] = eventTimeZoneOffset;
    if (bizLocation != null) json['bizLocation'] = bizLocation;
    if (readPoint != null) json['readPoint'] = readPoint;
    if (bizStep != null) json['bizStep'] = bizStep;
    if (disposition != null) json['disposition'] = disposition;
    if (action != null) json['action'] = action;
    if (childQuantityList != null) {
      json['childQuantityList'] = childQuantityList;
    }
    if (epcList != null) json['epcList'] = epcList;
    if (extensions != null) json['extensions'] = extensions;
    if (attributes != null) json['attributes'] = attributes;
    if (parentID != null) json['parentID'] = parentID;
    if (childEPCs != null) json['childEPCs'] = childEPCs;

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
    childQuantityList,
    epcList,
    extensions,
    attributes,
    parentID,
  ];
}