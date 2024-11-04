import 'package:json_annotation/json_annotation.dart';

enum Vocabulary {
  @JsonValue("urn:tilkal:platform:vocabulary:packaging")
  packaging,
  @JsonValue("urn:epcglobal:epcis:vtype:EPCClass")
  epcClass;

  const Vocabulary();
}
