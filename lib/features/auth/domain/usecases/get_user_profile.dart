

import '../repositories/auth_repository.dart';

class GetUserProfile {
  final AuthRepository repository;

  GetUserProfile(this.repository);

  Future<Map<String,dynamic>?> call({
    required String uid,
}){
    return repository.getUserProfile(uid: uid);
  }
}