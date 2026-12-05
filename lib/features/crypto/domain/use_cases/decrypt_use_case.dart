import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/crypto_result.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class DecryptUseCase {
  final CryptoRepository _repository;

  DecryptUseCase(this._repository);

  Future<ApiResult<CryptoResult>> invoke({
    required String algorithm,
    required String message,
    String key = '',
    int? p,
    int? q,
    int? e,
  }) => _repository.decrypt(
    algorithm: algorithm,
    message: message,
    key: key,
    p: p,
    q: q,
    e: e,
  );
}
