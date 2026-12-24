import 'dart:io';

import 'package:daily_calorie_ai/features/auth/domain/usecases/update_profile_photo.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/update_user_profile.dart';
import 'package:daily_calorie_ai/features/profile/data/datasources/cloudinary_data_source.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/create_user_profile.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/remove_profile_photo.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/save_calorie_goal.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final LogoutUser logoutUser;
  final AuthRepository repository;
  final ResetPassword resetPasswordUseCase;
  final CreateUserProfile createUserProfile;
  final GetUserProfile getUserProfileUseCase;
  final UpdateUserProfile updateUserProfileUseCase;
  final UpdateProfilePhoto updateProfilePhotoUseCase;
final CloudinaryDataSource cloudinaryDataSource;
final ImagePicker _imagePicker = ImagePicker();
  final RemoveProfilePhoto removeProfilePhotoUseCase;
  final SaveCalorieGoal saveCalorieGoalUseCase;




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
    required this.updateProfilePhotoUseCase,
    required this.cloudinaryDataSource,
    required this.removeProfilePhotoUseCase,
    required this.saveCalorieGoalUseCase,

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

  Future<void> pickAndUploadProfilePhoto() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = repository.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      // Step 1: Pick image from gallery
      final XFile? pickedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (pickedImage == null) return;

      // Step 2: Upload image to Cloudinary
      final photoUrl = await cloudinaryDataSource.uploadProfilePhoto(
        imageFile: File(pickedImage.path),
      );

      // Step 3: Save image URL in Firestore
      await updateProfilePhotoUseCase(
        uid: user.uid,
        photoUrl: photoUrl,
      );

      // Step 4: Reload user profile
      await loadUserProfile();

    } catch (error) {
      errorMessage.value = error.toString();
      print('Profile Photo Upload Error: $error');
    } finally {
      isLoading.value = false;
    }
  }

  // data save Firestore

  Future<bool> savePersonalizedCalorieGoal({
    required int age,
    required String gender,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required String goal,
    required int dailyCalorieTarget,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = repository.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      await saveCalorieGoalUseCase(
        uid: user.uid,
        age: age,
        gender: gender,
        heightCm: heightCm,
        weightKg: weightKg,
        activityLevel: activityLevel,
        goal: goal,
        dailyCalorieTarget: dailyCalorieTarget,
      );

      await loadUserProfile();

      print('Calorie Goal Saved Successfully');
      return true;
    } catch (error) {
      errorMessage.value = error.toString();
      print('Save Calorie Goal Error: $error');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  // Remove profile photo
  Future<void> removeProfilePhoto() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = repository.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found.');
      }

      await removeProfilePhotoUseCase(
        uid: user.uid,
      );

      await loadUserProfile();

    } catch (error) {
      errorMessage.value = error.toString();
      print('Remove Profile Photo Error: $error');
    } finally {
      isLoading.value = false;
    }
  }

}


















