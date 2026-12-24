
import '../repositories/auth_repository.dart';

class SaveCalorieGoal {
  final AuthRepository repository;

  SaveCalorieGoal(this.repository);

  Future<void> call({
    required String uid,
    required int age,
    required String gender,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required String goal,
    required int dailyCalorieTarget,
  }) {
    return repository.saveCalorieGoal(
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
