import '../repositories/auth_repository.dart';

class CreateUserProfile {
  final AuthRepository repository;

  CreateUserProfile(this.repository);

  Future<void> call({
    required String uid,
    required String fullName,
    required String email,
  }) {
    return repository.createProfileForExistingUser(
      uid: uid,
      fullName: fullName,
      email: email,
    );
  }
}