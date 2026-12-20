
import 'package:get/get.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final LogoutUser logoutUser;
  final AuthRepository repository;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
    required this.repository,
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
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await registerUser(
        email: email,
        password: password,
      );

      currentUser.value = user;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Login existing user
  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await loginUser(
        email: email,
        password: password,
      );

      currentUser.value = user;
    } catch (e) {
      errorMessage.value = e.toString();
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
