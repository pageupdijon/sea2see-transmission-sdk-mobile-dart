enum BizTransactionType {
  sale(value: "sale"),
  trade(value: "trade");

  final String value;
  const BizTransactionType({required this.value});
}
