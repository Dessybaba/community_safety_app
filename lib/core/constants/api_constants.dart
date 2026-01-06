class ApiConstants {
  // Base URL - will be loaded from --dart-define at build/run time if provided.
  // For Android emulator, http://10.0.2.2 points to the host machine.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:4000/api',
  );

  // Auth Endpoints (match Node backend)
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String getCurrentUser = '/auth/profile';

  // Incident Endpoints (match Node backend)
  static const String incidents = '/incidents';
  static const String verifiedIncidents = '/incidents/verified';
  static const String myIncidents = '/incidents/my-incidents';

  // We reuse the verified incidents endpoint for search/filter on the client
  static const String searchIncidents = '/incidents/verified';

  // Dynamic endpoints
  static String incidentById(String id) => '/incidents/$id';
  static String verifyIncident(String id) => '/incidents/$id/verify';
  static String resolveIncident(String id) => '/incidents/$id/resolve';

  // Headers
  static const String contentType = 'application/json';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
