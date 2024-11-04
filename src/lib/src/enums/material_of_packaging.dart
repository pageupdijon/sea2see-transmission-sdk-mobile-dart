enum MaterialOfPackaging {
  ldpe(label: "LDPE"),
  pp(label: "PP"),
  ps(label: "PS");

  const MaterialOfPackaging({required this.label});
  final String label;
}
