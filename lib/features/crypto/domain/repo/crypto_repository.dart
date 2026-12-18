import '../../../../core/networking/api_result.dart';
import '../../domain/entities/algorithm_catalog.dart';
import '../../domain/entities/crypto_result.dart';
import '../../domain/entities/dh_simulation.dart';
import '../../domain/entities/hash_result.dart';
import '../../domain/entities/health_status.dart';
import '../../domain/entities/text_crypto_result.dart';
import '../entities/algorithm_simulation.dart';

abstract class CryptoRepository {
  Future<ApiResult<HealthStatus>> checkHealth();

  Future<ApiResult<AlgorithmCatalog>> getAlgorithms();

  Future<ApiResult<HashResult>> hash({
    required String message,
    String algorithm = 'md5',
  });

  Future<ApiResult<CryptoResult>> encrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
    String? mode,
    String? iv,
  });

  Future<ApiResult<CryptoResult>> decrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
  });

  Future<ApiResult<DhSimulation>> simulateDh({
    required int prime,
    required int base,
    required int privateA,
    required int privateB,
  });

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
  });
  Future<ApiResult<TextCryptoResult>> encryptText({
    required String message,
    required String key,
  });

  Future<ApiResult<TextCryptoResult>> decryptText({
    required String message,
    required String key,
  });
}
