class DhSimulation {
  final int publicA;
  final int publicB;
  final int sharedKeyA;
  final int sharedKeyB;
  final bool keysMatch;

  const DhSimulation({
    required this.publicA,
    required this.publicB,
    required this.sharedKeyA,
    required this.sharedKeyB,
    required this.keysMatch,
  });
}
