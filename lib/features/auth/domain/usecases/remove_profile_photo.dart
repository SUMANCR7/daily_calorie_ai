
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';

class RemoveProfilePhoto {
  final AuthRepository repository;

  RemoveProfilePhoto(this.repository);

  Future<void> call({
    required String uid,
}){
    return repository.removeProfilePhoto(uid: uid);
  }
}