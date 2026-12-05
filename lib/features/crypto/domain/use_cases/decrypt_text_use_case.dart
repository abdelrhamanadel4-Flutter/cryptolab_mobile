import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/text_crypto_result.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class DecryptTextUseCase {
  final CryptoRepository _repository;

  DecryptTextUseCase(this._repository);

  Future<ApiResult<TextCryptoResult>> invoke({
    required String message,
    required String key,
  }) => _repository.decryptText(message: message, key: key);
}
