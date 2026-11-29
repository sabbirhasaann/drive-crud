import '../../domain/entities/google_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/services/auth_service.dart';
import '../models/google_user_model.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({
    required this.authService,
  });

  final AuthService authService;

  @override
  Future<void> initialize() async {}

  @override
  Future<GoogleUser?> restoreSession() async {
    try {
      final result = await authService.restoreSession();
      if (result != null) {
        final user = GoogleUserModel.fromJson(result);
        return user;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Future<GoogleUser?> signIn() async {
    try {
      final response = await authService.signIn();
      if (response != null) {
        final user = GoogleUserModel.fromJson(response);
        return user;
      }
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
