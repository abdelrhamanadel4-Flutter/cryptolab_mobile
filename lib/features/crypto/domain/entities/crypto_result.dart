class CryptoResult {
  final String algorithm;
  final String result;
  final Map<String, dynamic>? publicKey;
  final Map<String, dynamic>? privateKey;

  const CryptoResult({
    required this.algorithm,
    required this.result,
    this.publicKey,
    this.privateKey,
  });

  String? get publicExponent => _value('e');
  String? get modulus => _value('n');
  String? get privateExponent => _value('d');

  String? _value(String key) {
    final raw = publicKey?[key] ?? privateKey?[key];
    return raw?.toString();
  }
}
