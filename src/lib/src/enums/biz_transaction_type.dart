enum BizTransactionType {
  sale(value: "sale"),
  trade(value: "trade");

  final String value;
  @override
  String toString() => value;
  const BizTransactionType({required this.value});
}
