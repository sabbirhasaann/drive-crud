abstract final class AppConfig {
  static const String googleClientId = String.fromEnvironment(
    'CLIENT_ID',
  );

  static const String googleClientSecret = String.fromEnvironment(
    'CLIENT_SECRET',
  );

  static void validate() {
    if (googleClientId.isEmpty) {
      throw StateError('Missing GOOGLE_CLIENT_ID in build defines.');
    }
  }
}
