
import 'package:daily_calorie_ai/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<AuthUser> login({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<void> resetPassword({
    required String email,
  });

  Future<void> createProfileForExistingUser({
    required String uid,
    required String fullName,
    required String email,
  });

  Future<Map<String, dynamic>?> getUserProfile({
    required String uid,
  });

  Future<void> updateUserProfile({
    required String uid,
    required String fullName,
  });

  Future<void> updateProfilePhoto({
    required String uid,
    required String photoUrl,
});

  Future<void> removeProfilePhoto({
    required String uid,
});


  Future<void> saveCalorieGoal({
    required String uid,
    required int age,
    required String gender,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required String goal,
    required int dailyCalorieTarget,
  });


  AuthUser ? get currentUser;

  Stream<AuthUser ?> get authStateChanges;

}