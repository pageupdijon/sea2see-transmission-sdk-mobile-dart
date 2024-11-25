enum Vocabulary {
  packaging(label: "urn:tilkal:platform:vocabulary:packaging"),
  epcClass(label: "urn:epcglobal:epcis:vtype:EPCClass");

  final String label;
  const Vocabulary({required this.label});
}
