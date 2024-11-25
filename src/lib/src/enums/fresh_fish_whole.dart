enum FreshFishWhole {
  entire(label: "Entire"),
  gutted(label: "Gutted"),
  sliced(label: "Sliced"),
  steak(label: "Steak"),
  fillet(label: "Fillet");

  final String label;
  @override
  String toString() => label;

  const FreshFishWhole({required this.label});
}
