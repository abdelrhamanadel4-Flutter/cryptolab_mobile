class HealthStatus {
  final String status;
  final String service;

  const HealthStatus({required this.status, required this.service});

  bool get isHealthy => status.toLowerCase() == 'ok';
}
