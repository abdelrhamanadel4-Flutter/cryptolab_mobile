import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_error_model.dart';
import '../../domain/entities/crypto_result.dart';
import '../../domain/use_cases/decrypt_use_case.dart';
import '../../domain/use_cases/decrypt_text_use_case.dart';
import '../../domain/use_cases/encrypt_use_case.dart';
import '../../domain/use_cases/hash_text_use_case.dart';
import '../../domain/use_cases/simulate_dh_use_case.dart';
import 'crypto_playground_state.dart';

class CryptoPlaygroundCubit extends Cubit<CryptoPlaygroundState> {
  final HashTextUseCase _hashText;
  final EncryptUseCase _encrypt;
  final DecryptUseCase _decrypt;
  final DecryptTextUseCase _decryptText;
  final SimulateDhUseCase _simulateDh;

  CryptoPlaygroundCubit(
    this._hashText,
    this._encrypt,
    this._decrypt,
    this._decryptText,
    this._simulateDh,
  ) : super(const CryptoPlaygroundState());

  Future<void> hash(String message) async {
    _start();
    final result = await _hashText.invoke(message: message, algorithm: 'md5');
    result.when(
      success: (value) => emit(
        state
            .copyWith(
              isLoading: false,
              resultType: PlaygroundResultType.hash,
              hashResult: value,
              clearError: true,
              clearResult: true,
            )
            .copyWith(hashResult: value, resultType: PlaygroundResultType.hash),
      ),
      failure: _fail,
    );
  }

  Future<void> encrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
  }) => _crypt(
    decrypt: false,
    algorithm: algorithm,
    message: message,
    key: key,
    p: p,
    q: q,
    e: e,
  );

  Future<void> decrypt({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
  }) => _crypt(
    decrypt: true,
    algorithm: algorithm,
    message: message,
    key: key,
    p: p,
    q: q,
    e: e,
  );

  Future<void> decryptText({
    required String message,
    required String key,
  }) async {
    _start();
    final result = await _decryptText.invoke(message: message, key: key);
    result.when(
      success: (value) => emit(
        state.copyWith(
          isLoading: false,
          resultType: PlaygroundResultType.crypto,
          cryptoResult: CryptoResult(
            algorithm: value.algorithm,
            result: value.result,
          ),
          clearError: true,
        ),
      ),
      failure: _fail,
    );
  }

  Future<void> _crypt({
    required bool decrypt,
    required String algorithm,
    required String message,
    required String key,
    int? p,
    int? q,
    int? e,
  }) async {
    _start();
    final result = decrypt
        ? await _decrypt.invoke(
            algorithm: algorithm,
            message: message,
            key: key,
            p: p,
            q: q,
            e: e,
          )
        : await _encrypt.invoke(
            algorithm: algorithm,
            message: message,
            key: key,
            p: p,
            q: q,
            e: e,
          );
    result.when(
      success: (value) => emit(
        state
            .copyWith(
              isLoading: false,
              resultType: PlaygroundResultType.crypto,
              cryptoResult: value,
              clearError: true,
              clearResult: true,
            )
            .copyWith(
              cryptoResult: value,
              resultType: PlaygroundResultType.crypto,
            ),
      ),
      failure: _fail,
    );
  }

  Future<void> simulateDh({
    required int prime,
    required int base,
    required int privateA,
    required int privateB,
  }) async {
    _start();
    final result = await _simulateDh.invoke(
      prime: prime,
      base: base,
      privateA: privateA,
      privateB: privateB,
    );
    result.when(
      success: (value) => emit(
        state
            .copyWith(
              isLoading: false,
              resultType: PlaygroundResultType.diffieHellman,
              dhResult: value,
              clearError: true,
              clearResult: true,
            )
            .copyWith(
              dhResult: value,
              resultType: PlaygroundResultType.diffieHellman,
            ),
      ),
      failure: _fail,
    );
  }

  void _start() => emit(
    state.copyWith(isLoading: true, clearError: true, clearResult: true),
  );

  void _fail(ApiErrorModel error) =>
      emit(state.copyWith(isLoading: false, error: error, clearResult: true));

  void clear() => emit(const CryptoPlaygroundState());
}
