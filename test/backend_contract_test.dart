import 'package:cryptolab_mobile/features/crypto/data/mappers/crypto_mapper.dart';
import 'package:cryptolab_mobile/features/crypto/data/models/hash_dto.dart';
import 'package:cryptolab_mobile/features/crypto/data/models/algorithms_dto.dart';
import 'package:cryptolab_mobile/features/crypto/data/models/simulation_dto.dart';
import 'package:cryptolab_mobile/features/crypto/data/models/text_crypto_dto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('algorithms DTO captures the complete live API catalog', () {
    final result = AlgorithmsDto.fromJson({
      'hashing': ['MD5'],
      'encryption': ['S-DES (single 8-bit block)', 'RSA (educational integer)'],
      'text_encryption': ['S-DES (UTF-8, no padding, hexadecimal ciphertext)'],
      'key_generation': ['RSA'],
      'simulation': ['MD5', 'S-DES', 'RSA', 'Diffie-Hellman'],
      'key_exchange': ['Diffie-Hellman'],
      'notes': ['MD5 is one-way.', 'S-DES is educational only.'],
    }).toEntity();

    expect(result.keyExchange, ['Diffie-Hellman']);
    expect(result.textEncryption, hasLength(1));
    expect(result.keyGeneration, ['RSA']);
    expect(result.simulation, hasLength(4));
    expect(result.notes, hasLength(2));
  });

  test('hash DTO reads the live API response field names', () {
    final result = HashResponseDto.fromJson({
      'algorithm': 'MD5',
      'input': 'CryptoLab phase verification',
      'hash': '93f09b0d872afcd3af485bcaa17af26e',
      'hash_length': 32,
    });

    expect(result.toEntity().hashLength, 32);
    expect(result.toEntity().hash, '93f09b0d872afcd3af485bcaa17af26e');
  });

  test('text encryption DTO reads the live API response field names', () {
    final result = TextCryptoResponseDto.fromJson({
      'algorithm': 's-des',
      'result': 'e0c7',
      'block_count': 2,
    });

    expect(result.toEntity().result, 'e0c7');
    expect(result.toEntity().blockCount, 2);
  });

  test('simulation DTO maps DH response values and steps', () {
    final result = SimulationResponseDto.fromJson({
      'algorithm': 'diffie-hellman',
      'steps': [
        {
          'title': 'Public parameters',
          'explanation': 'Use the submitted values.',
          'input': 'prime=23, base=5',
          'output': 'prime=23, base=5',
        },
      ],
      'result': '2',
      'public_a': 8,
      'public_b': 19,
      'shared_key_a': 2,
      'shared_key_b': 2,
      'keys_match': true,
    }).toEntity();

    expect(result.algorithm, 'diffie-hellman');
    expect(result.steps.single.output, 'prime=23, base=5');
    expect(result.result, '2');
  });
}
