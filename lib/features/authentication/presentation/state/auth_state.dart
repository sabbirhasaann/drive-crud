import '../../domain/entities/google_user.dart';

enum AuthStatus {
  restoring,
  authenticated,
  unAuthenticated,
}

class AuthState {
  final AuthStatus status;
  final GoogleUser? user;

  AuthState({
    required this.status,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? status,
    GoogleUser? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }
}
