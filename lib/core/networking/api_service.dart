import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/networking/api_constants.dart';
import '../../../features/crypto/data/models/algorithms_dto.dart';
import '../../../features/crypto/data/models/crypto_dto.dart';
import '../../../features/crypto/data/models/hash_dto.dart';
import '../../../features/crypto/data/models/health_dto.dart';
import '../../../features/crypto/data/models/text_crypto_dto.dart';
import '../../../features/crypto/data/models/simulation_dto.dart';

part 'api_service.g.dart';

@RestApi()
abstract class CryptoApiService {
  factory CryptoApiService(Dio dio, {String? baseUrl}) = _CryptoApiService;

  @GET(EndPoints.health)
  Future<HealthDto> getHealth();

  @GET(EndPoints.algorithms)
  Future<AlgorithmsDto> getAlgorithms();

  @POST(EndPoints.hash)
  Future<HashResponseDto> hash(@Body() HashRequestDto request);

  @POST(EndPoints.encrypt)
  Future<CryptoResponseDto> encrypt(@Body() CryptoRequestDto request);

  @POST(EndPoints.decrypt)
  Future<CryptoResponseDto> decrypt(@Body() CryptoRequestDto request);

  @POST(EndPoints.simulate)
  Future<SimulationResponseDto> simulate(@Body() SimulationRequestDto request);

  @POST(EndPoints.encryptText)
  Future<TextCryptoResponseDto> encryptText(
    @Body() TextCryptoRequestDto request,
  );

  @POST(EndPoints.decryptText)
  Future<TextCryptoResponseDto> decryptText(
    @Body() TextCryptoRequestDto request,
  );
}
