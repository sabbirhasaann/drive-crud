import '../../domain/entities/google_user.dart';

class GoogleUserModel extends GoogleUser {
  GoogleUserModel({
    required super.sub,
    required super.email,
    required super.emailVerified,
    super.name,
    super.givenName,
    super.familyName,
    super.picture,
  });

  factory GoogleUserModel.fromJson(Map<String, dynamic> json) {
    return GoogleUserModel(
      sub: json['sub'].toString(),
      email: (json['email'] as String?) ?? '',
      emailVerified: (json['email_verified'] as bool?) ?? false,
      name: json['name'] as String?,
      givenName: json['given_name'] as String?,
      familyName: json['family_name'] as String?,
      picture: json['picture'] as String?,
    );
  }
}
