

import 'package:daily_calorie_ai/features/food_diary/domain/repositories/food_diary_repository.dart';

class DeleteFood {
  final FoodDiaryRepository repository;
  
  DeleteFood({required this.repository});
  
  Future<void> call({
    required String uid,
    required String foodId,
})async{
    await repository.deleteFood(
        uid: uid,
        foodId: foodId);
  }
}