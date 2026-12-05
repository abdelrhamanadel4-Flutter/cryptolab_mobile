import '../../../../../core/networking/api_error_model.dart';
import '../../../domain/entities/algorithm_simulation.dart';

enum DhSimulationStatus { idle, loading, ready, error }

class DhSimulationState {
  final DhSimulationStatus status;
  final AlgorithmSimulation? result;
  final int stepIndex;
  final ApiErrorModel? error;

  const DhSimulationState({
    this.status = DhSimulationStatus.idle,
    this.result,
    this.stepIndex = 0,
    this.error,
  });

  DhSimulationState copyWith({
    DhSimulationStatus? status,
    AlgorithmSimulation? result,
    int? stepIndex,
    ApiErrorModel? error,
    bool clearError = false,
    bool clearResult = false,
  }) => DhSimulationState(
    status: status ?? this.status,
    result: clearResult ? null : (result ?? this.result),
    stepIndex: stepIndex ?? this.stepIndex,
    error: clearError ? null : (error ?? this.error),
  );
}
