import 'base_fish_part.dart';

enum WholeFishPart implements BaseFishPart {
  entire(label: "Entire"),
  gutted(label: "Gutted");

  @override
  final String label;
  @override
  String toString() => label;

  const WholeFishPart({required this.label});
}
