import 'base_marketable_size_range.dart';

enum HeavyMarketableSizeRange implements BaseMarketableSizeRange {
  oneFiveToTwo(label: "1.5 - 2kg", value: "1500-2000"),
  twoToTwoFive(label: "2 - 2.5kg", value: "2000-2500"),
  twoFiveToThree(label: "2.5 - 3kg", value: "2500-3000"),
  moreThanThree(label: " > 3kg", value: "3000");

  @override
  final String label;
  @override
  final String value;
  @override
  String toString() => label;

  const HeavyMarketableSizeRange({
    required this.label,
    required this.value,
  });
}
