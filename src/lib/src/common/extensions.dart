extension IntExtensions on int {
  bool isInRange(int min, int max) => this >= min && this <= max;
}

extension NullableIntExtension on int? {
  bool isInRange(int min, int max) => this != null && this!.isInRange(min, max);
}

extension StringExtensions on String? {
  String removeStringIfContains(String character) {
    if (this!.contains(character)) {
      return this!.replaceAll(character, "");
    }
    return this!;
  }
}
