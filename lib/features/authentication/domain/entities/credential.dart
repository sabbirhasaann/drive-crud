class Credential {
  final String accessToken;
  final String? refreshToken;
  final String? idToken;
  final String? tokenType;
  final List<String> scopes;
  final DateTime? expiresIn;

  Credential({
    required this.accessToken,
    this.refreshToken,
    this.idToken,
    this.tokenType,
    required this.scopes,
    this.expiresIn,
  });
}
