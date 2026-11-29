import '../entities/google_user.dart';

abstract class AuthRepository {
  Future<GoogleUser?> signIn();
  Future<GoogleUser?> restoreSession();
  Future<void> initialize();
  Future<void> signOut();
}
