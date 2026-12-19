import 'package:daily_calorie_ai/features/auth/domain/entities/auth_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/logout_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/register_user.dart';
import 'package:get/get.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/login_user.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final LogoutUser logoutUser;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
  });
  final RxBool isLoading = false.obs;
  final Rxn<AuthUser> currentUser = Rxn<AuthUser>();
  final RxString errorMessage = ''.obs;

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
          password: password);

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
    required String password}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await loginUser(
          email: email,
          password: password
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
