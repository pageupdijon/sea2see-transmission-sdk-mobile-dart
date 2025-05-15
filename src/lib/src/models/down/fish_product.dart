class FishProduct {
  final String rowId;
  final String category;
  final String descriptionShort;

  FishProduct({
    required this.rowId,
    required this.category,
    required this.descriptionShort,
  });

  factory FishProduct.fromJson(Map<String, dynamic> json) {
    return FishProduct(
      rowId: json['rowId'] as String,
      category: json['category'] as String,
      descriptionShort: json['descriptionShort'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'rowId': rowId,
    'category': category,
    'descriptionShort': descriptionShort,
  };
}