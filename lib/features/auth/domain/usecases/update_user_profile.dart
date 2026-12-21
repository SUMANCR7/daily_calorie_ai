

import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserProfile {
  final AuthRepository repository;

  UpdateUserProfile(this.repository);

  Future<void> call({
   required String uid,
  required String fullName,
}){
    return repository.updateUserProfile(
    uid: uid,
    fullName: fullName,);
}
}