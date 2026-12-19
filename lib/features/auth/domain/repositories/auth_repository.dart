
import 'package:daily_calorie_ai/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> register({
    required String email,
    required String password,
});
  Future<AuthUser> login({
    required String email,
    required String password,
});

  Future<void> logout();

  AuthUser ? get currentUser;

  Stream<AuthUser ?> get authStateChanges;

}