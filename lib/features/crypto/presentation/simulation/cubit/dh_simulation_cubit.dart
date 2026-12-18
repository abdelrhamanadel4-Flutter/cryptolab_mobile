import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/networking/api_result.dart';
import '../../../domain/use_cases/simulate_algorithm_use_case.dart';
import 'dh_simulation_state.dart';

class DhSimulationCubit extends Cubit<DhSimulationState> {
  final SimulateAlgorithmUseCase _simulate;

  DhSimulationCubit(this._simulate) : super(const DhSimulationState());

  Future<void> run({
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
  }) async {
    emit(const DhSimulationState(status: DhSimulationStatus.loading));
    final response = await _simulate.invoke(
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
    response.when(
      success: (result) => emit(
        DhSimulationState(status: DhSimulationStatus.ready, result: result),
      ),
      failure: (error) => emit(
        DhSimulationState(status: DhSimulationStatus.error, error: error),
      ),
    );
  }

  void next() {
    final steps = state.result?.steps;
    if (steps == null || state.stepIndex >= steps.length - 1) return;
    emit(state.copyWith(stepIndex: state.stepIndex + 1));
  }

  void previous() {
    if (state.stepIndex <= 0) return;
    emit(state.copyWith(stepIndex: state.stepIndex - 1));
  }

  void restart() {
    if (state.result == null) return;
    emit(state.copyWith(stepIndex: 0));
  }

  void clear() => emit(const DhSimulationState());
}
