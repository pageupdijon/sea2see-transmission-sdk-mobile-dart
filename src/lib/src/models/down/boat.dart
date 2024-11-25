class Boat {
  String rowId;
  String country;
  String name;
  Boat({required this.rowId, required this.country, required this.name});

  Boat.fromJson(Map<String, dynamic> data)
      : name = data['name'],
        rowId = data['rowId'],
        country = data['country'];

  Map<String, dynamic> toJson(Boat instance) => <String, dynamic>{
        'rowId': rowId,
        'country': country,
        'name': name,
      };
}
