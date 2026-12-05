import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/health_status.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class CheckHealthUseCase {
  final CryptoRepository _repository;

  CheckHealthUseCase(this._repository);

  Future<ApiResult<HealthStatus>> invoke() => _repository.checkHealth();
}
