import '../entities/user.dart';

abstract class AuthRepository {
  Future<User?> signIn();
  Future<User?> restoreSession();
  Future<void> initialize();
  Future<void> signOut();
}
