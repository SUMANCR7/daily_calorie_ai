import 'package:firebase_auth/firebase_auth.dart';

import '../../data/firebase_auth_data_source.dart';
import '../../data/firestore_user_data_source.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDataSource dataSource;
  final FirestoreUserDataSource firestoreDataSource;

  AuthRepositoryImpl(
      this.dataSource,
      this.firestoreDataSource,
      );

  AuthUser _mapUser(User user) {
    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  Future<AuthUser> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final result = await dataSource.register(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) {
      throw Exception('User registration failed.');
    }
try {
  await firestoreDataSource.saveUserProfile(
    uid: user.uid,
    fullName: fullName,
    email: email,
  );
  print('Firestore Profile Saved Successfully');
}catch (error, stackTrace) {
  print('Firestore Save Error: $error');
  print('Firestore Stack Trace: $stackTrace');
  rethrow;}
    return _mapUser(user);
  }

  @override
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final result = await dataSource.login(
      email: email,
      password: password,
    );

    final user = result.user;

    if (user == null) {
      throw Exception('Login failed.');
    }

    return _mapUser(user);
  }

  @override
  Future<void> logout() async {
    await dataSource.logout();
  }

  @override
  Future<void> resetPassword({
    required String email,
  }) async {
    await dataSource.resetPassword(
      email: email,
    );
  }

  @override
  Future<void> createProfileForExistingUser({
    required String uid,
    required String fullName,
    required String email,
  }) async {
    await firestoreDataSource.createProfileForExistingUser(
      uid: uid,
      fullName: fullName,
      email: email,
    );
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

  @override
  Future<Map<String, dynamic>?> getUserProfile({
    required String uid,
  }) async {
    return await firestoreDataSource.getUserProfile(
      uid: uid,
    );
  }

  @override
  Future<void> updateUserProfile({
    required String uid,
    required String fullName,
}){
    return firestoreDataSource.updateUserProfile(
        uid: uid,
        fullName: fullName,);
  }

  @override
  Future<void> updateProfilePhoto({
    required String uid,
    required String photoUrl,
}){
    return firestoreDataSource.updateProfilePhoto(
        uid: uid,
        photoUral: photoUrl,);
  }

  @override
  Future<void> removeProfilePhoto({
    required String uid,
}){
    return firestoreDataSource.removeProfilePhoto(uid: uid);
  }


  @override
  Future<void> saveCalorieGoal({
    required String uid,
    required int age,
    required String gender,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required String goal,
    required int dailyCalorieTarget,
  }) {
    return firestoreDataSource.saveCalorieGoal(
      uid: uid,
      age: age,
      gender: gender,
      heightCm: heightCm,
      weightKg: weightKg,
      activityLevel: activityLevel,
      goal: goal,
      dailyCalorieTarget: dailyCalorieTarget,
    );
  }


}














