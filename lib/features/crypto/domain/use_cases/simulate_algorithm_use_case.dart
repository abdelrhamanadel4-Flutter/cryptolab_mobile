import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/algorithm_simulation.dart';
import '../repo/crypto_repository.dart';

@injectable
class SimulateAlgorithmUseCase {
  final CryptoRepository _repository;

  SimulateAlgorithmUseCase(this._repository);

  Future<ApiResult<AlgorithmSimulation>> invoke({
    required String algorithm,
    String? message,
    String? key,
    int? prime,
    int? base,
    int? privateA,
    int? privateB,
    int? p,
    int? q,
    int? e,
    String? mode,
    String? iv,
  }) => _repository.simulateAlgorithm(
    algorithm: algorithm,
    message: message,
    key: key,
    prime: prime,
    base: base,
    privateA: privateA,
    privateB: privateB,
    p: p,
    q: q,
    e: e,
    mode: mode,
    iv: iv,
  );
}
