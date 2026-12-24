
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/datasources/food_diary_data_source.dart';
import '../../domain/entities/food_entry.dart';
import '../../domain/repositories/food_diary_repository.dart';
//import '../datasources/food_diary_data_source.dart';

class FoodDiaryRepositoryImpl implements FoodDiaryRepository {
  final FoodDiaryDataSource dataSource;

  FoodDiaryRepositoryImpl({required this.dataSource});

  @override
  Future<void> addFood({
    required String uid,
    required FoodEntry foodEntry,
  }) async {
    await dataSource.addFood(
      uid: uid,
      foodData: {
        'foodName': foodEntry.foodName,
        'quantity': foodEntry.quantity,
        'mealType': foodEntry.mealType,
        'calories': foodEntry.calories,
        'protein': foodEntry.protein,
        'carbs': foodEntry.carbs,
        'fat': foodEntry.fat,
        'loggedAt': Timestamp.fromDate(foodEntry.loggedAt),
      },
    );
  }

  @override
  Future<List<FoodEntry>> getFoodEntries({
    required String uid,
  }) async {
    final foodList = await dataSource.getFoodEntries(uid: uid);

    return foodList.map((food) {
      return FoodEntry(
        id: food['id'],
        foodName: food['foodName'],
        quantity: food['quantity'],
        mealType: food['mealType'],
        calories: (food['calories'] as num).toDouble(),
        protein: (food['protein'] as num).toDouble(),
        carbs: (food['carbs'] as num).toDouble(),
        fat: (food['fat'] as num).toDouble(),
        loggedAt: (food['loggedAt'] as Timestamp).toDate(),
      );
    }).toList();
  }

  // Delete food
@override
  Future<void> deleteFood({
    required String uid,
    required String foodId,
})async{
    await dataSource.deleteFood(
        uid: uid,
        foodId: foodId);
}

// Update food

  @override
  Future<void> updateFood({
    required String uid,
    required FoodEntry foodEntry,
  }) async {
    await dataSource.updateFood(
      uid: uid,
      foodId: foodEntry.id!,
      foodData: {
        'foodName': foodEntry.foodName,
        'quantity': foodEntry.quantity,
        'mealType': foodEntry.mealType,
        'calories': foodEntry.calories,
        'protein': foodEntry.protein,
        'carbs': foodEntry.carbs,
        'fat': foodEntry.fat,
        'loggedAt': Timestamp.fromDate(foodEntry.loggedAt),
      },
    );
  }

}













