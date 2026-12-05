import '../../../../../core/networking/api_result.dart';
import '../../models/algorithms_dto.dart';
import '../../models/crypto_dto.dart';
import '../../models/hash_dto.dart';
import '../../models/health_dto.dart';
import '../../models/text_crypto_dto.dart';
import '../../models/simulation_dto.dart';

abstract class CryptoRemoteDataSource {
  Future<ApiResult<HealthDto>> checkHealth();

  Future<ApiResult<AlgorithmsDto>> getAlgorithms();

  Future<ApiResult<HashResponseDto>> hash(HashRequestDto request);

  Future<ApiResult<CryptoResponseDto>> encrypt(CryptoRequestDto request);

  Future<ApiResult<CryptoResponseDto>> decrypt(CryptoRequestDto request);

  Future<ApiResult<SimulationResponseDto>> simulate(
    SimulationRequestDto request,
  );

  Future<ApiResult<TextCryptoResponseDto>> encryptText(
    TextCryptoRequestDto request,
  );

  Future<ApiResult<TextCryptoResponseDto>> decryptText(
    TextCryptoRequestDto request,
  );
}
