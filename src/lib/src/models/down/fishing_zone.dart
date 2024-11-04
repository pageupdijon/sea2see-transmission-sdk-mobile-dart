class FishingZone {
  String rowId;
  String country;
  String displayId;

  FishingZone.fromJson(Map<String, dynamic> data)
      : displayId = data['displayId'],
        rowId = data['rowId'],
        country = data['country'];

  FishingZone({
    required this.rowId,
    required this.country,
    required this.displayId,
  });
}
