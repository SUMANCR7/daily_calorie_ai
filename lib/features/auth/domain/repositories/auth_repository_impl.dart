import 'package:daily_calorie_ai/features/auth/data/firebase_auth_data_source.dart';
import 'package:daily_calorie_ai/features/auth/domain/entities/auth_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  AuthUser _mapUser(user) {
    return AuthUser(uid: user.uid, email: user.email ?? '');
  }

  @override
  Future<AuthUser> register({
    required String email,
    required String password,
  }) async {
    final result = await dataSource.register(email: email, password: password);
    return _mapUser(result.user);
  }

  @override
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final result = await dataSource.login(email: email, password: password);

    return _mapUser(result.user);
  }

  @override
  Future<void> logout() async {
    await dataSource.logout();
  }

  @override
  AuthUser? get currentUser {
    final user = dataSource.currentUser;

    if (user == null) return null;

    return _mapUser(user);
  }

  @override
  Stream<AuthUser?> get authStateChanges {
    return dataSource.authStateChanges.map(
      (user) => user == null ? null : _mapUser(user),
    );
  }
}
