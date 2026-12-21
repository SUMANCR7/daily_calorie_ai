import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';

class UpdateProfilePhoto {
  final AuthRepository repository;

  UpdateProfilePhoto(this.repository);

  Future<void> call({required String uid, required String photoUrl}) {
    return repository.updateProfilePhoto(uid: uid, photoUrl: photoUrl);
  }
}
