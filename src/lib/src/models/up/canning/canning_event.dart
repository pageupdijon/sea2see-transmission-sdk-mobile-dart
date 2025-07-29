import 'package:equatable/equatable.dart';
import 'package:sea2see_transmission/sea2see_transmission.dart';
import 'package:sea2see_transmission/src/models/up/up.dart';

class CanningEvent extends Equatable {
  final String kind;
  final String? vocabulary;
  final String? id;
  final String? type;
  final Map<String, dynamic>? attributes;
  final String? locale;
  final String? eventID;
  final String? eventType;
  final DateTime? eventTime;
  final String? eventTimeZoneOffset;
  final String? bizLocation;
  final String? readPoint;
  final String? bizStep;
  final String? disposition;
  final String? action;
  final List<String>? epcList;
  final List<String>? bizTransactionList;
  final List<SourceItem>? sourceList;
  final List<DestinationItem>? destinationList;
  final List<QuantityList>? quantityList;
  final List<QuantityList>? inputQuantityList;
  final List<QuantityList>? outputQuantityList;
  final Map<String, String>? extensions;

  const CanningEvent({
    required this.kind,
    this.vocabulary,
    this.id,
    this.type,
    this.attributes,
    this.locale,
    this.eventID,
    this.eventType,
    this.eventTime,
    this.eventTimeZoneOffset,
    this.bizLocation,
    this.readPoint,
    this.bizStep,
    this.disposition,
    this.action,
    this.epcList,
    this.bizTransactionList,
    this.sourceList,
    this.destinationList,
    this.quantityList,
    this.inputQuantityList,
    this.outputQuantityList,
    this.extensions,
  });

  factory CanningEvent.masterData({
    required String id,
    required Map<String, String> attributes,
    String locale = "en-US",
    String vocabulary = "urn:epcglobal:epcis:vtype:EPCClass",
  }) {
    return CanningEvent(
      kind: "MasterData",
      vocabulary: vocabulary,
      id: id,
      attributes: attributes,
      locale: locale,
    );
  }

  factory CanningEvent.transformation({
    required String eventID,
    required DateTime eventTime,
    required String bizLocation,
    required List<QuantityList> inputQuantityList,
    required List<QuantityList> outputQuantityList,
    Map<String, String>? extensions,
    String eventType = "TransformationEvent",
    String eventTimeZoneOffset = "+02:00",
    String? readPoint,
    String bizStep = "urn:epcglobal:cbv:bizstep:transforming",
    String disposition = "urn:epcglobal:cbv:disp:active",
    String action = "OBSERVE",
  }) {
    return CanningEvent(
      kind: "Event",
      eventID: eventID,
      eventType: eventType,
      eventTime: eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset,
      bizLocation: bizLocation,
      readPoint: readPoint,
      bizStep: bizStep,
      disposition: disposition,
      action: action,
      inputQuantityList: inputQuantityList,
      outputQuantityList: outputQuantityList,
      extensions: extensions ?? const {"comments": "canning"},
    );
  }

  factory CanningEvent.bizTransaction({
    required String id,
    required String type,
    required DateTime eventTime,
    String eventTimeZoneOffset = "+02:00",
    String? bizLocation,
    String disposition = "WAITING",
    Map<String, dynamic>? attributes,
    List<String>? epcList,
    List<String>? bizTransactionList,
    List<SourceItem>? sourceList,
    List<DestinationItem>? destinationList,
    List<QuantityList>? quantityList,
  }) {
    return CanningEvent(
      kind: "Biztransaction",
      id: id,
      type: type,
      eventTime: eventTime,
      eventTimeZoneOffset: eventTimeZoneOffset,
      bizLocation: bizLocation,
      disposition: disposition,
      attributes: attributes,
      epcList: epcList,
      bizTransactionList: bizTransactionList,
      sourceList: sourceList,
      destinationList: destinationList,
      quantityList: quantityList,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {'kind': kind};

    if (vocabulary != null) json['vocabulary'] = vocabulary;
    if (id != null) json['id'] = id;
    if (attributes != null) json['attributes'] = attributes;
    if (locale != null) json['locale'] = locale;
    if (type != null) json['type'] = type;
    if (eventID != null) json['eventID'] = eventID;
    if (eventType != null) json['eventType'] = eventType;
    if (eventTime != null) json['eventTime'] = eventTime!.toIso8601String();
    if (eventTimeZoneOffset != null) json['eventTimeZoneOffset'] = eventTimeZoneOffset;
    if (bizLocation != null) json['bizLocation'] = bizLocation;
    if (readPoint != null) json['readPoint'] = readPoint;
    if (bizStep != null) json['bizStep'] = bizStep;
    if (disposition != null) json['disposition'] = disposition;
    if (action != null) json['action'] = action;
    if (epcList != null) json['epcList'] = epcList;
    if (bizTransactionList != null) json['bizTransactionList'] = bizTransactionList;
    if (sourceList != null) json['sourceList'] = sourceList!.map((e) => e.toJson()).toList();
    if (destinationList != null) json['destinationList'] = destinationList!.map((e) => e.toJson()).toList();
    if (quantityList != null) json['quantityList'] = quantityList!.map((e) => e.toJson()).toList();
    if (inputQuantityList != null) json['inputQuantityList'] = inputQuantityList!.map((e) => e.toJson()).toList();
    if (outputQuantityList != null) json['outputQuantityList'] = outputQuantityList!.map((e) => e.toJson()).toList();
    if (extensions != null) json['extensions'] = extensions;

    return json;
  }

  @override
  List<Object?> get props => [
        kind,
        vocabulary,
        id,
        attributes,
        locale,
        eventID,
        eventType,
        eventTime,
        eventTimeZoneOffset,
        bizLocation,
        readPoint,
        bizStep,
        disposition,
        action,
        epcList,
        bizTransactionList,
        sourceList,
        destinationList,
        quantityList,
        inputQuantityList,
        outputQuantityList,
        extensions,
      ];
}