class FinalProduct {
  final String rowId;
  final String category;
  final String descriptionShort;

  FinalProduct({
    required this.rowId,
    required this.category,
    required this.descriptionShort,
  });

  factory FinalProduct.fromJson(Map<String, dynamic> json) {
    return FinalProduct(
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