class Buyer {
  String rowId;
  String country;
  String displayId;

  Buyer({required this.rowId, required this.country, required this.displayId});

  Buyer.fromJson(Map<String, dynamic> data)
      : displayId = data['displayId'],
        rowId = data['rowId'],
        country = data['country'];

  Map<String, dynamic> toJson() => <String, dynamic>{
        'rowId': rowId,
        'country': country,
        'displayId': displayId,
      };
}
