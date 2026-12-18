import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../data_sources/remote/crypto_remote_data_source.dart';
import '../mappers/crypto_mapper.dart';
import '../models/crypto_dto.dart';
import '../models/hash_dto.dart';
import '../models/text_crypto_dto.dart';
import '../models/simulation_dto.dart';
import '../../domain/entities/algorithm_catalog.dart';
import '../../domain/entities/crypto_result.dart';
import '../../domain/entities/dh_simulation.dart';
import '../../domain/entities/hash_result.dart';
import '../../domain/entities/health_status.dart';
import '../../domain/entities/text_crypto_result.dart';
import '../../domain/entities/algorithm_simulation.dart';
import '../../domain/repo/crypto_repository.dart';

@Injectable(as: CryptoRepository)
class CryptoRepositoryImpl implements CryptoRepository {
  final CryptoRemoteDataSource _remote;

  CryptoRepositoryImpl(this._remote);

  @override
  Future<ApiResult<HealthStatus>> checkHealth() async {
    final result = await _remote.checkHealth();
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<AlgorithmCatalog>> getAlgorithms() async {
    final result = await _remote.getAlgorithms();
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<HashResult>> hash({
    required String message,
    String algorithm = 'md5',
  }) async {
    final result = await _remote.hash(
      HashRequestDto(algorithm: algorithm, message: message),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<CryptoResult>> encrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
    String? mode,
    String? iv,
  }) async {
    final result = await _remote.encrypt(
      CryptoRequestDto(
        algorithm: algorithm,
        message: message,
        key: key,
        p: p,
        q: q,
        e: e,
        mode: mode,
        iv: iv,
      ),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<CryptoResult>> decrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
  }) async {
    final result = await _remote.decrypt(
      CryptoRequestDto(
        algorithm: algorithm,
        message: message,
        key: key,
        p: p,
        q: q,
        e: e,
      ),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<DhSimulation>> simulateDh({
    required int prime,
    required int base,
    required int privateA,
    required int privateB,
  }) async {
    final result = await _remote.simulate(
      SimulationRequestDto(
        algorithm: 'diffie-hellman',
        prime: prime,
        base: base,
        privateA: privateA,
        privateB: privateB,
      ),
    );
    return result.when(
      success: (data) {
        final publicA = data.publicA;
        final publicB = data.publicB;
        final sharedKeyA = data.sharedKeyA;
        final sharedKeyB = data.sharedKeyB;
        final keysMatch = data.keysMatch;
        if (publicA == null ||
            publicB == null ||
            sharedKeyA == null ||
            sharedKeyB == null ||
            keysMatch == null) {
          return const ApiResult.failure(
            ApiErrorModel(
              code: 'invalid_response',
              message: 'Diffie-Hellman response is missing key values.',
            ),
          );
        }
        return ApiResult.success(
          DhSimulation(
            publicA: publicA,
            publicB: publicB,
            sharedKeyA: sharedKeyA,
            sharedKeyB: sharedKeyB,
            keysMatch: keysMatch,
          ),
        );
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<AlgorithmSimulation>> simulateAlgorithm({
    required String algorithm,
    String? message,
    String? key,
    int? prime,
    int? base,
    int? privateA,
    int? privateB,
    int? p,
    int? q,
    int? e,
    String? mode,
    String? iv,
  }) async {
    final result = await _remote.simulate(
      SimulationRequestDto(
        algorithm: algorithm,
        message: message,
        key: key,
        prime: prime,
        base: base,
        privateA: privateA,
        privateB: privateB,
        p: p,
        q: q,
        e: e,
        mode: mode,
        iv: iv,
      ),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<TextCryptoResult>> encryptText({
    required String message,
    required String key,
  }) async {
    final result = await _remote.encryptText(
      TextCryptoRequestDto(message: message, key: key),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<TextCryptoResult>> decryptText({
    required String message,
    required String key,
  }) async {
    final result = await _remote.decryptText(
      TextCryptoRequestDto(message: message, key: key),
    );
    return result.when(
      success: (data) => ApiResult.success(data.toEntity()),
      failure: (error) => ApiResult.failure(error),
    );
  }
}
