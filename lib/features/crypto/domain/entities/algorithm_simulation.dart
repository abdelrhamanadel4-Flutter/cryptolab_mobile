class AlgorithmSimulation {
  final String algorithm;
  final List<AlgorithmSimulationStep> steps;
  final String result;

  const AlgorithmSimulation({
    required this.algorithm,
    required this.steps,
    required this.result,
  });
}

class AlgorithmSimulationStep {
  final String title;
  final String explanation;
  final String input;
  final String output;

  const AlgorithmSimulationStep({
    required this.title,
    required this.explanation,
    required this.input,
    required this.output,
  });
}
