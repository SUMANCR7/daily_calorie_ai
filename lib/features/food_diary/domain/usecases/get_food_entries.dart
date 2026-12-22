
import 'package:daily_calorie_ai/features/food_diary/domain/entities/food_entry.dart';
import 'package:daily_calorie_ai/features/food_diary/domain/repositories/food_diary_repository.dart';

class GetFoodEntries {
  final FoodDiaryRepository repository;

  GetFoodEntries({required this.repository});

  Future<List<FoodEntry>> call({
    required String uid,
})async{
    return await repository.getFoodEntries(uid: uid);
  }
}