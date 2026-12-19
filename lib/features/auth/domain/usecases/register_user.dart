

import 'package:daily_calorie_ai/features/auth/domain/entities/auth_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<AuthUser> call({
    required String email,
    required String password,
}){
    return repository.register(
        email: email,
        password: password);
  }
}