class FishingZone {
  String rowId;
  String country;
  String displayId;

  FishingZone({
    required this.rowId,
    required this.country,
    required this.displayId,
  });

  FishingZone.fromJson(Map<String, dynamic> data)
      : displayId = data['displayId'],
        rowId = data['rowId'],
        country = data['country'];

  Map<String, dynamic> toJson() => <String, dynamic>{
        'rowId': rowId,
        'country': country,
        'displayId': displayId,
      };
}
