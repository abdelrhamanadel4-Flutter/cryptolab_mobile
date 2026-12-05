import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/hash_result.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class HashTextUseCase {
  final CryptoRepository _repository;

  HashTextUseCase(this._repository);

  Future<ApiResult<HashResult>> invoke({
    required String message,
    String algorithm = 'md5',
  }) => _repository.hash(message: message, algorithm: algorithm);
}
