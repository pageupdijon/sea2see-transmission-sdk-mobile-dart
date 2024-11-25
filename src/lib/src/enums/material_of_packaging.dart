enum MaterialOfPackaging {
  ldpe(label: "LDPE"),
  pp(label: "PP"),
  ps(label: "PS");

  final String label;

  @override
  String toString() => label;
  const MaterialOfPackaging({required this.label});
}
