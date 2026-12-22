
import 'package:get/get.dart';

import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/food_entry.dart';
import '../../domain/usecases/add_food.dart';

class FoodDiaryController extends GetxController {
  final AddFood addFoodUseCase;
  final AuthRepository authRepository;

  FoodDiaryController({
    required this.addFoodUseCase,
    required this.authRepository,
  });

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  Future<bool> saveFood({
    required String foodName,
    required String quantity,
    required String mealType,
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = authRepository.currentUser;

      if (user == null) {
        throw Exception('Please login first.');
      }

      final foodEntry = FoodEntry(
        foodName: foodName,
        quantity: quantity,
        mealType: mealType,
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
        loggedAt: DateTime.now(),
      );

      await addFoodUseCase(
        uid: user.uid,
        foodEntry: foodEntry,
      );

      return true;
    } catch (error) {
      errorMessage.value = error.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
