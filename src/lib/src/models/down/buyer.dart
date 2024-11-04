class Buyer {
  String rowId;
  String country;
  String displayId;

  Buyer.fromJson(Map<String, dynamic> data)
      : displayId = data['displayId'],
        rowId = data['rowId'],
        country = data['country'];

  Buyer({required this.rowId, required this.country, required this.displayId});
}
