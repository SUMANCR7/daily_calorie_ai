

import 'package:daily_calorie_ai/features/food_diary/domain/entities/food_entry.dart';
import 'package:daily_calorie_ai/features/food_diary/domain/repositories/food_diary_repository.dart';

class UpdateFood {
  final FoodDiaryRepository repository;

  UpdateFood({required this.repository});

  Future<void> call({
    required String uid,
    required FoodEntry foodEntry,
})async{
    await repository.updateFood(
        uid: uid,
        foodEntry: foodEntry);
  }
}