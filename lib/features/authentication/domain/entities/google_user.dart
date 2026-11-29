class GoogleUser {
  const GoogleUser({
    required this.sub,
    required this.email,
    required this.emailVerified,
    this.name,
    this.givenName,
    this.familyName,
    this.picture,
  });

  final String sub;
  final String email;
  final bool emailVerified;
  final String? name;
  final String? givenName;
  final String? familyName;
  final String? picture;
}
