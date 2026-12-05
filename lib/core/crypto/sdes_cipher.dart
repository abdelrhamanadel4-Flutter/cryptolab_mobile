import 'dart:convert';

/// Simplified DES for the app's educational chat and attack demonstrations.
/// This cipher has a 10-bit key and is not suitable for real security.
abstract final class SdesCipher {
  static const ciphertextPrefix = 'sdes1:';

  static const _p10 = [3, 5, 2, 7, 4, 10, 1, 9, 8, 6];
  static const _p8 = [6, 3, 7, 4, 8, 5, 10, 9];
  static const _ip = [2, 6, 3, 1, 4, 8, 5, 7];
  static const _inverseIp = [4, 1, 3, 5, 7, 2, 8, 6];
  static const _expansion = [4, 1, 2, 3, 2, 3, 4, 1];
  static const _p4 = [2, 4, 3, 1];
  static const _s0 = [
    [1, 0, 3, 2],
    [3, 2, 1, 0],
    [0, 2, 1, 3],
    [3, 1, 3, 2],
  ];
  static const _s1 = [
    [0, 1, 2, 3],
    [2, 0, 1, 3],
    [3, 0, 1, 0],
    [2, 1, 0, 3],
  ];

  static bool isValidKey(String key) => RegExp(r'^[01]{10}$').hasMatch(key);

  static int keyValue(String key) {
    if (!isValidKey(key)) {
      throw const FormatException('S-DES requires exactly 10 binary key bits.');
    }
    return int.parse(key, radix: 2);
  }

  static String formatKey(int key) => key.toRadixString(2).padLeft(10, '0');

  static String encryptText(String plaintext, String key) {
    final keyBits = keyValue(key);
    final encrypted = encryptBytes(utf8.encode(plaintext), keyBits);
    final hex = encrypted
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join();
    return '$ciphertextPrefix$hex';
  }

  static String decryptText(String ciphertext, String key) {
    final keyBits = keyValue(key);
    final encoded = ciphertext.startsWith(ciphertextPrefix)
        ? ciphertext.substring(ciphertextPrefix.length)
        : ciphertext;
    final hex = encoded.replaceAll(RegExp(r'\s+'), '');
    if (hex.isEmpty ||
        hex.length.isOdd ||
        !RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      throw const FormatException('The message is not valid S-DES ciphertext.');
    }
    final encrypted = <int>[
      for (var index = 0; index < hex.length; index += 2)
        int.parse(hex.substring(index, index + 2), radix: 16),
    ];
    return utf8.decode(decryptBytes(encrypted, keyBits));
  }

  static List<int> encryptBytes(List<int> bytes, int key) => [
    for (final byte in bytes) encryptBlock(byte, key),
  ];

  static List<int> decryptBytes(List<int> bytes, int key) => [
    for (final byte in bytes) decryptBlock(byte, key),
  ];

  static int encryptBlock(int plaintext, int key) {
    final (key1, key2) = _roundKeys(key);
    var block = _permute(plaintext, 8, _ip);
    block = _round(block, key1);
    block = ((block & 0x0f) << 4) | ((block & 0xf0) >> 4);
    block = _round(block, key2);
    return _permute(block, 8, _inverseIp);
  }

  static int decryptBlock(int ciphertext, int key) {
    final (key1, key2) = _roundKeys(key);
    var block = _permute(ciphertext, 8, _ip);
    block = _round(block, key2);
    block = ((block & 0x0f) << 4) | ((block & 0xf0) >> 4);
    block = _round(block, key1);
    return _permute(block, 8, _inverseIp);
  }

  static (int, int) _roundKeys(int key) {
    final permuted = _permute(key, 10, _p10);
    var left = (permuted >> 5) & 0x1f;
    var right = permuted & 0x1f;
    left = _rotate5(left, 1);
    right = _rotate5(right, 1);
    final key1 = _permute((left << 5) | right, 10, _p8);
    left = _rotate5(left, 2);
    right = _rotate5(right, 2);
    final key2 = _permute((left << 5) | right, 10, _p8);
    return (key1, key2);
  }

  static int _round(int block, int roundKey) {
    final left = (block >> 4) & 0x0f;
    final right = block & 0x0f;
    final mixed = _permute(right, 4, _expansion) ^ roundKey;
    final leftBox = (mixed >> 4) & 0x0f;
    final rightBox = mixed & 0x0f;
    final substituted = (_sbox(leftBox, _s0) << 2) | _sbox(rightBox, _s1);
    return ((left ^ _permute(substituted, 4, _p4)) << 4) | right;
  }

  static int _sbox(int input, List<List<int>> box) {
    final row = (((input >> 3) & 1) << 1) | (input & 1);
    final column = (input >> 1) & 0x03;
    return box[row][column];
  }

  static int _rotate5(int value, int amount) =>
      ((value << amount) | (value >> (5 - amount))) & 0x1f;

  static int _permute(int input, int inputBits, List<int> positions) {
    var output = 0;
    for (final position in positions) {
      output = (output << 1) | ((input >> (inputBits - position)) & 1);
    }
    return output;
  }
}
