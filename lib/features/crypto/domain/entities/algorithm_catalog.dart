class AlgorithmCatalog {
  final List<String> hashing;
  final List<String> encryption;
  final List<String> keyExchange;
  final List<String> textEncryption;
  final List<String> keyGeneration;
  final List<String> simulation;
  final List<String> notes;
  final String? note;

  const AlgorithmCatalog({
    required this.hashing,
    required this.encryption,
    required this.keyExchange,
    this.textEncryption = const [],
    this.keyGeneration = const [],
    this.simulation = const [],
    this.notes = const [],
    this.note,
  });

  List<String> get all => [...hashing, ...encryption, ...keyExchange];
}
