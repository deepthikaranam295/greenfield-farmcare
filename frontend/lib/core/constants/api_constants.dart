class ApiConstants {
  static const String baseUrl = 'http://localhost:8080/api/v1';

  // Auth - Keycloak
  static const String keycloakBaseUrl = 'http://localhost:8180';
  static const String keycloakRealm = 'greenfield';
  // Public Flutter client — create this in Keycloak (no secret needed)
  static const String keycloakClientId = 'greenfield-flutter';
  static const String keycloakRedirectUri = 'com.greenfield.farmcare://callback';
  static const String keycloakIssuer =
      '$keycloakBaseUrl/realms/$keycloakRealm';

  // User endpoints
  static const String users = '$baseUrl/users';

  // Farm endpoints
  static const String farms = '$baseUrl/farms';
  static const String myFarms = '$baseUrl/farms/my-farms';

  // Farm Updates endpoints
  static const String farmUpdates = '$baseUrl/farm-updates';

  // Notification endpoints
  static const String notifications = '$baseUrl/notifications';
  static const String myNotifications = '$baseUrl/notifications/my';

  // Camera endpoints
  static const String cameras = '$baseUrl/cameras';
}
