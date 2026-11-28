import '../entities/user.dart';

abstract class AuthService {
  Future<void> initialize();
  Future<User?> restoreSession();
  Future<User?> signIn();
  Future<void> signOut();
}
