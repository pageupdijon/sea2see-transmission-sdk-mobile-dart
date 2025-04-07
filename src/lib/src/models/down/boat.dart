class Boat {
  String rowId;
  String country;
  String name;
  String vesselId;
  Boat(
      {required this.rowId,
      required this.country,
      required this.name,
      required this.vesselId});

  Boat.fromJson(Map<String, dynamic> data)
      : name = data['name'],
        rowId = data['rowId'],
        country = data['country'],
        vesselId = data['attributes']?['VESSELID'] ?? "";

  Map<String, dynamic> toJson(Boat instance) => <String, dynamic>{
        'rowId': rowId,
        'country': country,
        'name': name,
        'vesselId': vesselId,
      };
}
