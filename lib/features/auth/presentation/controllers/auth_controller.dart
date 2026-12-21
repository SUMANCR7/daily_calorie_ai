import 'package:daily_calorie_ai/features/auth/domain/usecases/update_user_profile.dart';
import 'package:get/get.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/create_user_profile.dart';
import '../../domain/usecases/get_user_profile.dart';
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
  final CreateUserProfile createUserProfile;
  final GetUserProfile getUserProfileUseCase;
  final UpdateUserProfile updateUserProfileUseCase;

  final Rxn<Map<String, dynamic>> userProfile =
  Rxn<Map<String, dynamic>>();

  final RxBool isProfileLoading = false.obs;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
    required this.repository,
    required this.resetPasswordUseCase,
    required this.createUserProfile,
    required this.getUserProfileUseCase,
    required this.updateUserProfileUseCase,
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
  Future<void> recoverUserProfile({
    required String fullName,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = repository.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      await createUserProfile(
        uid: user.uid,
        fullName: fullName,
        email: user.email,
      );
    } catch (error) {
      errorMessage.value = error.toString();
      print('Profile Recovery Error: $error');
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

  Future<void> loadUserProfile() async {
    try {
      isProfileLoading.value = true;

      final user = repository.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      final profile = await getUserProfileUseCase(
        uid: user.uid,
      );

      userProfile.value = profile;
    } catch (error) {
      errorMessage.value = error.toString();
      print('Load Profile Error: $error');
    } finally {
      isProfileLoading.value = false;
    }
  }

  // Update Profile
Future<void> updateProfile({
    required String fullName,
})async{
    try{
      isLoading.value = true;
      errorMessage.value = '';

      final user = repository.currentUser;

      if(user == null){
        throw Exception('No logged-in user found.');
      }
      await updateUserProfileUseCase(
        uid: user.uid,
        fullName: fullName,
      );

      await loadUserProfile();
    }catch (error){
      errorMessage.value = error.toString();
      print('Update Profile Error: $error');
    }finally{{
      isLoading.value = false;
    }}
}
}


















