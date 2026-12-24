

import 'package:daily_calorie_ai/features/food_diary/domain/entities/food_entry.dart';

abstract class FoodDiaryRepository {
  Future<void> addFood({
    required String uid,
    required FoodEntry foodEntry,
});

  Future<List<FoodEntry>> getFoodEntries({
    required String uid,
});

  Future<void> deleteFood({
    required String uid,
    required String foodId,
});

  Future<void> updateFood({
    required String uid,
    required FoodEntry foodEntry,
});

}















