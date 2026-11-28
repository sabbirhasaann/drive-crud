import '../../domain/entities/user.dart';

enum AuthStatus {
  restoring,
  authenticated,
  unAuthenticated,
}

class AuthState {
  final AuthStatus status;
  final User? user;

  AuthState({
    required this.status,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }
}
