
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../food_diary/presentation/controllers/food_diary_controller.dart';
import '../../data/datasources/gemini_data_source.dart';
import '../../domain/entities/food_analysis_model.dart';
import 'image_picker_controller.dart';

class FoodAnalysisController extends GetxController {
  final GeminiDataSource _dataSource;
  final FoodImagePickerController _imagePickerController;

  FoodAnalysisController(
      this._dataSource,
      this._imagePickerController,
      );

  final isLoading = false.obs;
  final isSaving = false.obs;

  // Original Gemini analysis result.
  final Rxn<FoodAnalysisModel> analysisResult =
  Rxn<FoodAnalysisModel>();

  final errorMessage = ''.obs;

  // Editable fields.
  final foodNameController = TextEditingController();
  final caloriesController = TextEditingController();
  final proteinController = TextEditingController();
  final carbsController = TextEditingController();
  final fatController = TextEditingController();

  Future<void> analyzeSelectedImage() async {
    final image = _imagePickerController.selectedImage.value;

    if (image == null) {
      errorMessage.value = 'Please select a food image first.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    analysisResult.value = null;

    try {
      final result = await _dataSource
          .analyzeFoodImage(image)
          .timeout(const Duration(seconds: 150));

      analysisResult.value = result;

      foodNameController.text = result.foodName;
      caloriesController.text = result.calories.toString();
      proteinController.text = result.protein.toString();
      carbsController.text = result.carbs.toString();
      fatController.text = result.fat.toString();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Get the user's edited nutrition data.
  FoodAnalysisModel? get editedResult {
    final foodName = foodNameController.text.trim();

    final calories = double.tryParse(
      caloriesController.text.trim(),
    );
    final protein = double.tryParse(
      proteinController.text.trim(),
    );
    final carbs = double.tryParse(
      carbsController.text.trim(),
    );
    final fat = double.tryParse(
      fatController.text.trim(),
    );

    if (foodName.isEmpty ||
        calories == null ||
        protein == null ||
        carbs == null ||
        fat == null) {
      return null;
    }

    final values = [calories, protein, carbs, fat];

    if (values.any((value) =>
    !value.isFinite || value < 0)) {
      return null;
    }

    return FoodAnalysisModel(
      foodName: foodName,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
    );
  }

  // Save edited AI analysis to Firestore.
  Future<bool> saveEditedFood({
    required String quantity,
    required String mealType,
  }) async {
    if (analysisResult.value == null) {
      errorMessage.value = 'Please analyze a food image first.';
      return false;
    }

    final result = editedResult;

    if (result == null) {
      errorMessage.value =
      'Please enter valid food and nutrition values.';
      return false;
    }

    if (quantity.trim().isEmpty || mealType.trim().isEmpty) {
      errorMessage.value =
      'Please enter quantity and select meal type.';
      return false;
    }

    isSaving.value = true;
    errorMessage.value = '';

    try {
      final foodDiaryController =
      Get.find<FoodDiaryController>();

      final success = await foodDiaryController.saveFood(
        foodName: result.foodName,
        quantity: quantity.trim(),
        mealType: mealType,
        calories: result.calories,
        protein: result.protein,
        carbs: result.carbs,
        fat: result.fat,
      );

      if (!success) {
        errorMessage.value =
            foodDiaryController.errorMessage.value;
        return false;
      }

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    foodNameController.dispose();
    caloriesController.dispose();
    proteinController.dispose();
    carbsController.dispose();
    fatController.dispose();

    super.onClose();
  }
}
