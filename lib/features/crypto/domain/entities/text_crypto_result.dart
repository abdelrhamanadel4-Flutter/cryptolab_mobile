class TextCryptoResult {
  final String algorithm;
  final String result;
  final int blockCount;

  const TextCryptoResult({
    required this.algorithm,
    required this.result,
    required this.blockCount,
  });
}
