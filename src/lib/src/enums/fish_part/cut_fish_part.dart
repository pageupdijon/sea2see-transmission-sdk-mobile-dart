import 'base_fish_part.dart';

enum CutFishPart implements BaseFishPart {
  whole(label: "Whole"),
  drawn(label: "Drawn"),
  dressend(label: "Dressed"),
  steakSlices(label: "Steak/Slices"),
  fillet(label: "Fillet");

  @override
  final String label;
  @override
  String toString() => label;

  const CutFishPart({required this.label});
}
