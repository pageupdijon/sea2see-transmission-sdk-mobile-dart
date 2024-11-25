enum MarketableSizeRange {
  threeHundredToFourHundred(label: "300 - 400g", value: "300-400"),
  fourHundredToSixHundred(label: "400 - 600g", value: "400-600"),
  sixHundredToEightHundred(label: "600 - 800g", value: "600-800"),
  eightHundredToTenHundred(label: "800 - 1000g", value: "800-1000"),
  tenHundredToFifteenHundred(label: "1000 - 1500g", value: "1000-1500");

  final String label;
  final String value;
  @override
  String toString() => label;

  const MarketableSizeRange({
    required this.label,
    required this.value,
  });
}
