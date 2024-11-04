enum FreshFishWhole {
  entire(label: "Entire"),
  gutted(label: "Gutted");

  const FreshFishWhole({required this.label});
  final String label;
}
