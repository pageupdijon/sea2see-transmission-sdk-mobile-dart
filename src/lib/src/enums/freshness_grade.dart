enum FreshnessGrade {
  e(label: "E"),
  a(label: "A"),
  b(label: "B"),
  unfit(label: "Unfit - C");

  const FreshnessGrade({required this.label});
  final String label;
}
