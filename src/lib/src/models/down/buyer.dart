class Buyer {
  String name;
  String rowId;
  String country;

  Buyer({required this.rowId, required this.country, required this.name});

  Buyer.fromJson(Map<String, dynamic> data)
      : name = data['attributes']?['name'] ?? "",
        rowId = data['rowId'],
        country = data['country'];

  Map<String, dynamic> toJson() => <String, dynamic>{
        'rowId': rowId,
        'country': country,
        'name': name,
      };
}
