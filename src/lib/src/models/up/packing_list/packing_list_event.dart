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
  final List<Map<String, String>>? childQuantityList;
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
    this.epcList,
    this.extensions,
    this.attributes,
    this.parentID
  });

  factory PackingListEvent.certificate({
    required DateTime dateOfShipment,
    required String packingListNumber,
    // required List<String> batchNumbers,
    // required Map<String, String> batchQuantities,
    required String containerNumber,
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
      epcList: ["urn:tilkal:platform:id:sscc:obj:$containerNumber"],
    );
  }

  factory PackingListEvent.aggregationEvent({
    required String packingListNumber,
    required String containerNumber,
    required DateTime dateOfShipment,
    required String processedQuantity,
    required String processedProductGtin,
    required String rawFishBatchNumber,
  }) {
    return PackingListEvent(
      kind: "Event",
      eventID: "urn:tilkal:platform:event:22184463313737015000",
      type: "AggregationEvent",
      eventTime: dateOfShipment,
      eventTimeZoneOffset: "+02:00",
      bizLocation: "urn:tilkal:platform:id:sgln:loc:diversomare.asiservy",
      readPoint: null,
      bizStep: "urn:epcglobal:cbv:bizstep:packing",
      disposition: "urn:epcglobal:cbv:disp:active",
      action: "ADD",
      childQuantityList: [
        {
          "epcClass": "urn:tilkal:platform:id:lgtin:class:diversomare.$processedProductGtin.PTAAA07"
        }
      ],
      parentID: "urn:tilkal:platform:id:sscc:obj:$containerNumber",
      extensions: const {
        "comments": "packing"
      },
      attributes: {
        "urn:tilkal:platform:mda#bboxQuantity(PC)": processedQuantity,
      }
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
    if (childQuantityList != null) json['childQuantityList'] = childQuantityList;
    if (epcList != null) json['epcList'] = epcList;
    if (extensions != null) json['extensions'] = extensions;
    if (attributes != null) json['attributes'] = attributes;
    if (parentID != null) json['parentID'] = parentID;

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
    parentID
  ];
}
