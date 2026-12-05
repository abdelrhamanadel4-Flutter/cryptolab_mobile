class HashResult {
  final String algorithm;
  final String input;
  final String hash;
  final int hashLength;

  const HashResult({
    required this.algorithm,
    required this.input,
    required this.hash,
    required this.hashLength,
  });
}
