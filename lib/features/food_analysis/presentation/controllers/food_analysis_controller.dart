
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
  final portionGramsController = TextEditingController();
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

      if (!result.estimatedGrams.isFinite ||
          result.estimatedGrams <= 0) {
        throw Exception('Invalid estimated food weight.');
      }

      analysisResult.value = result;

      foodNameController.text = result.foodName;
      portionGramsController.text =
          result.estimatedGrams.toStringAsFixed(0);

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

  // Recalculate nutrition using the original Gemini result.
  void updatePortionSize(String value) {
    final original = analysisResult.value;

    if (original == null) return;

    final selectedGrams = double.tryParse(value.trim());

    if (selectedGrams == null ||
        !selectedGrams.isFinite ||
        selectedGrams <= 0) {
      errorMessage.value = 'Enter a valid portion size in grams.';
      return;
    }

    final ratio = selectedGrams / original.estimatedGrams;

    final calories = original.calories * ratio;
    final protein = original.protein * ratio;
    final carbs = original.carbs * ratio;
    final fat = original.fat * ratio;

    caloriesController.text = calories.round().toString();
    proteinController.text = protein.toStringAsFixed(1);
    carbsController.text = carbs.toStringAsFixed(1);
    fatController.text = fat.toStringAsFixed(1);

    errorMessage.value = '';
  }

  // Get the user's edited nutrition data.
  FoodAnalysisModel? get editedResult {
    final foodName = foodNameController.text.trim();

    final estimatedGrams = double.tryParse(
      portionGramsController.text.trim(),
    );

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
        estimatedGrams == null ||
        calories == null ||
        protein == null ||
        carbs == null ||
        fat == null) {
      return null;
    }

    final values = [
      estimatedGrams,
      calories,
      protein,
      carbs,
      fat,
    ];

    if (values.any((value) =>
    !value.isFinite || value <= 0 && values.indexOf(value) == 0 ||
        value < 0)) {
      return null;
    }

    return FoodAnalysisModel(
      foodName: foodName,
      estimatedGrams: estimatedGrams,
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
    portionGramsController.dispose();
    caloriesController.dispose();
    proteinController.dispose();
    carbsController.dispose();
    fatController.dispose();

    super.onClose();
  }
}
