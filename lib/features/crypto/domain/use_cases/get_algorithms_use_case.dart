import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/algorithm_catalog.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class GetAlgorithmsUseCase {
  final CryptoRepository _repository;

  GetAlgorithmsUseCase(this._repository);

  Future<ApiResult<AlgorithmCatalog>> invoke() => _repository.getAlgorithms();
}
