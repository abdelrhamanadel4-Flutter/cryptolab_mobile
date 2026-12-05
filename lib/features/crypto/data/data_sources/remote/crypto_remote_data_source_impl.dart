import 'package:injectable/injectable.dart';

import '../../../../../core/networking/api_error_handler.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../../core/networking/api_service.dart';
import '../../models/algorithms_dto.dart';
import '../../models/crypto_dto.dart';
import '../../models/hash_dto.dart';
import '../../models/health_dto.dart';
import '../../models/text_crypto_dto.dart';
import '../../models/simulation_dto.dart';
import 'crypto_remote_data_source.dart';

@Injectable(as: CryptoRemoteDataSource)
class CryptoRemoteDataSourceImpl implements CryptoRemoteDataSource {
  final CryptoApiService _apiService;

  CryptoRemoteDataSourceImpl(this._apiService);

  @override
  Future<ApiResult<HealthDto>> checkHealth() async {
    try {
      return ApiResult.success(await _apiService.getHealth());
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<AlgorithmsDto>> getAlgorithms() async {
    try {
      return ApiResult.success(await _apiService.getAlgorithms());
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<HashResponseDto>> hash(HashRequestDto request) async {
    try {
      return ApiResult.success(await _apiService.hash(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<CryptoResponseDto>> encrypt(CryptoRequestDto request) async {
    try {
      return ApiResult.success(await _apiService.encrypt(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<CryptoResponseDto>> decrypt(CryptoRequestDto request) async {
    try {
      return ApiResult.success(await _apiService.decrypt(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<SimulationResponseDto>> simulate(
    SimulationRequestDto request,
  ) async {
    try {
      return ApiResult.success(await _apiService.simulate(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<TextCryptoResponseDto>> encryptText(
    TextCryptoRequestDto request,
  ) async {
    try {
      return ApiResult.success(await _apiService.encryptText(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<TextCryptoResponseDto>> decryptText(
    TextCryptoRequestDto request,
  ) async {
    try {
      return ApiResult.success(await _apiService.decryptText(request));
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
