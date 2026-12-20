import 'package:get/get.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/reset_password.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final LogoutUser logoutUser;
  final AuthRepository repository;
  final ResetPassword resetPasswordUseCase;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
    required this.repository,
    required this.resetPasswordUseCase,
  });

  final RxBool isLoading = false.obs;
  final Rxn<AuthUser> currentUser = Rxn<AuthUser>();
  final RxString errorMessage = ''.obs;

  // Listen to authentication changes
  Stream<AuthUser?> get authStateChanges {
    return repository.authStateChanges;
  }

  // Register new user
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      currentUser.value = await registerUser(
        fullName: fullName,
        email: email,
        password: password,
      );
    } catch (error, stackTrace) {
      errorMessage.value = error.toString();
      print('Registration Error: $error');
      print('Stack Trace: $stackTrace');
    } finally {
      isLoading.value = false;
    }
  }

  // Login existing user
  Future<void> login({required String email, required String password}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await loginUser(email: email, password: password);

      currentUser.value = user;
    } catch (error) {
      errorMessage.value = error.toString();
      print('Login Error: $error');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await resetPasswordUseCase(
        email: email,
      );
    } catch (error) {
      errorMessage.value = error.toString();
      print('Password Reset Error: $error');
    } finally {
      isLoading.value = false;
    }
  }

  // Logout user
  Future<void> logout() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await logoutUser();

      currentUser.value = null;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
