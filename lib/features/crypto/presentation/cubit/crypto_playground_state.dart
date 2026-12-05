import '../../domain/entities/crypto_result.dart';
import '../../domain/entities/dh_simulation.dart';
import '../../domain/entities/hash_result.dart';
import '../../../../core/networking/api_error_model.dart';

enum PlaygroundResultType { hash, crypto, diffieHellman }

class CryptoPlaygroundState {
  final bool isLoading;
  final ApiErrorModel? error;
  final PlaygroundResultType? resultType;
  final HashResult? hashResult;
  final CryptoResult? cryptoResult;
  final DhSimulation? dhResult;

  const CryptoPlaygroundState({
    this.isLoading = false,
    this.error,
    this.resultType,
    this.hashResult,
    this.cryptoResult,
    this.dhResult,
  });

  CryptoPlaygroundState copyWith({
    bool? isLoading,
    ApiErrorModel? error,
    bool clearError = false,
    PlaygroundResultType? resultType,
    HashResult? hashResult,
    CryptoResult? cryptoResult,
    DhSimulation? dhResult,
    bool clearResult = false,
  }) => CryptoPlaygroundState(
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : (error ?? this.error),
    resultType: clearResult ? null : (resultType ?? this.resultType),
    hashResult: clearResult ? null : (hashResult ?? this.hashResult),
    cryptoResult: clearResult ? null : (cryptoResult ?? this.cryptoResult),
    dhResult: clearResult ? null : (dhResult ?? this.dhResult),
  );
}
