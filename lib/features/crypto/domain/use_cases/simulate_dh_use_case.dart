import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../../domain/entities/dh_simulation.dart';
import '../../domain/repo/crypto_repository.dart';

@injectable
class SimulateDhUseCase {
  final CryptoRepository _repository;

  SimulateDhUseCase(this._repository);

  Future<ApiResult<DhSimulation>> invoke({
    required int prime,
    required int base,
    required int privateA,
    required int privateB,
  }) => _repository.simulateDh(
    prime: prime,
    base: base,
    privateA: privateA,
    privateB: privateB,
  );
}
