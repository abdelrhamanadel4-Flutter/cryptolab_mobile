import '../models/algorithms_dto.dart';
import '../models/crypto_dto.dart';
import '../models/hash_dto.dart';
import '../models/health_dto.dart';
import '../models/text_crypto_dto.dart';
import '../models/simulation_dto.dart';
import '../../domain/entities/algorithm_catalog.dart';
import '../../domain/entities/crypto_result.dart';
import '../../domain/entities/hash_result.dart';
import '../../domain/entities/health_status.dart';
import '../../domain/entities/text_crypto_result.dart';
import '../../domain/entities/algorithm_simulation.dart';

extension HealthDtoMapper on HealthDto {
  HealthStatus toEntity() => HealthStatus(status: status, service: service);
}

extension AlgorithmsDtoMapper on AlgorithmsDto {
  AlgorithmCatalog toEntity() => AlgorithmCatalog(
    hashing: hashing,
    encryption: encryption,
    keyExchange: keyExchange,
    textEncryption: textEncryption,
    keyGeneration: keyGeneration,
    simulation: simulation,
    notes: notes,
    note: note ?? notes.join(' '),
  );
}

extension HashResponseDtoMapper on HashResponseDto {
  HashResult toEntity() => HashResult(
    algorithm: algorithm,
    input: input,
    hash: hash,
    hashLength: hashLength,
  );
}

extension CryptoResponseDtoMapper on CryptoResponseDto {
  CryptoResult toEntity() => CryptoResult(
    algorithm: algorithm,
    result: result,
    publicKey: publicKey,
    privateKey: privateKey,
  );
}

extension TextCryptoResponseDtoMapper on TextCryptoResponseDto {
  TextCryptoResult toEntity() => TextCryptoResult(
    algorithm: algorithm,
    result: result,
    blockCount: blockCount,
  );
}

extension SimulationResponseDtoMapper on SimulationResponseDto {
  AlgorithmSimulation toEntity() => AlgorithmSimulation(
    algorithm: algorithm,
    result: result,
    steps: steps
        .map(
          (step) => AlgorithmSimulationStep(
            title: step.title,
            explanation: step.explanation,
            input: step.input,
            output: step.output,
          ),
        )
        .toList(growable: false),
  );
}
