

import 'package:daily_calorie_ai/features/food_diary/domain/entities/food_entry.dart';
import 'package:daily_calorie_ai/features/food_diary/domain/repositories/food_diary_repository.dart';

class AddFood {
  final FoodDiaryRepository repository;

  AddFood({required this.repository});

  Future<void> call({
    required String uid,
    required FoodEntry foodEntry,
})async{
    await repository.addFood(
        uid: uid,
        foodEntry: foodEntry);
  }

}