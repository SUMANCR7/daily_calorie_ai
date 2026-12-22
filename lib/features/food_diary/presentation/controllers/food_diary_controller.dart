
import 'package:get/get.dart';

import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/food_entry.dart';
import '../../domain/usecases/add_food.dart';
import '../../domain/usecases/get_food_entries.dart';

class FoodDiaryController extends GetxController {

  final AddFood addFoodUseCase;
  final AuthRepository authRepository;
  final GetFoodEntries getFoodEntriesUseCase;

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final foodEntries = <FoodEntry>[].obs;

  FoodDiaryController({
    required this.addFoodUseCase,
    required this.getFoodEntriesUseCase,
    required this.authRepository,
  });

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


  Future<void> loadFoodEntries() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = authRepository.currentUser;

      if (user == null) {
        throw Exception('Please login first.');
      }

      final entries = await getFoodEntriesUseCase(
        uid: user.uid,
      );

      foodEntries.assignAll(entries);
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
