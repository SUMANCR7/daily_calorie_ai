
import 'package:daily_calorie_ai/features/food_diary/domain/usecases/update_food.dart';
import 'package:get/get.dart';

import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/food_entry.dart';
import '../../domain/usecases/add_food.dart';
import '../../domain/usecases/delete_food.dart';
import '../../domain/usecases/get_food_entries.dart';

class FoodDiaryController extends GetxController {

  final AddFood addFoodUseCase;
  final AuthRepository authRepository;
  final GetFoodEntries getFoodEntriesUseCase;
  final DeleteFood deleteFoodUseCase;
  final UpdateFood updateFoodUseCase;



  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final foodEntries = <FoodEntry>[].obs;

  FoodDiaryController({
    required this.addFoodUseCase,
    required this.getFoodEntriesUseCase,
    required this.authRepository,
    required this.deleteFoodUseCase,
    required this.updateFoodUseCase,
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

      // Refresh food diary after saving
      await loadFoodEntries();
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

  Future<bool> deleteFoodEntry({
    required String foodId,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = authRepository.currentUser;

      if (user == null) {
        throw Exception('Please login first.');
      }

      await deleteFoodUseCase(
        uid: user.uid,
        foodId: foodId,
      );

      await loadFoodEntries();

      return true;
    } catch (error) {
      errorMessage.value = error.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateFoodEntry({
    required FoodEntry foodEntry,
})async{
    try{
      isLoading.value = true;
      errorMessage.value = '';

      final user = authRepository.currentUser;

      if(user == null){
        throw Exception('Please login first');
      }
      await updateFoodUseCase(
        uid: user.uid,
        foodEntry: foodEntry,
      );
      await loadFoodEntries();

      return true;
    }catch(error){
      errorMessage.value = error.toString();
      return false;
    }finally{
      isLoading.value = false;
    }
  }

}

















