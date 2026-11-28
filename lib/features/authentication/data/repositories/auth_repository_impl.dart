import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/services/auth_service.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({
    required this.authService,
  });

  final AuthService authService;

  @override
  Future<void> initialize() async {}

  @override
  Future<User?> restoreSession() async {
    try {
      final user = await authService.restoreSession();
      if (user != null) {
        return user;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<User?> signIn() async {
    try {
      final user = await authService.signIn();
      return user;
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<void> signOut() async {
    await authService.signOut();
  }
}
