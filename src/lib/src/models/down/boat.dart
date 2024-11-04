class Boat {
  String rowId;
  String country;
  String name;

  factory Boat.fromJson(Map<String, dynamic> data) => Boat(
        name: data['name'],
        rowId: data['rowId'],
        country: data['country'],
      );

  Boat({required this.rowId, required this.country, required this.name});
}
