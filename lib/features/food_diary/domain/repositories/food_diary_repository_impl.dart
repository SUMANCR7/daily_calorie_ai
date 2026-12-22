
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
}
