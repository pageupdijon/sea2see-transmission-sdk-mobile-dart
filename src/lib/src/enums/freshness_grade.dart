enum FreshnessGrade {
  e(label: "E"),
  a(label: "A"),
  b(label: "B"),
  unfit(label: "Unfit - C");

  final String label;
  @override
  String toString() => label;

  const FreshnessGrade({required this.label});
}
