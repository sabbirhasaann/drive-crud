abstract class AuthService {
  Future<void> initialize();
  Future<Map<String, dynamic>?> restoreSession();
  Future<Map<String, dynamic>?> signIn();
  Future<void> signOut();
}
