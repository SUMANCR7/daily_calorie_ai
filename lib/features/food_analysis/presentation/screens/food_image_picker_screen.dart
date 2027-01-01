import 'dart:io';

import 'package:daily_calorie_ai/features/food_analysis/presentation/controllers/food_analysis_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/image_picker_controller.dart';

class FoodImagePickerScreen extends StatefulWidget {
  const FoodImagePickerScreen({super.key});

  @override
  State<FoodImagePickerScreen> createState() => _FoodImagePickerScreenState();
}

class _FoodImagePickerScreenState extends State<FoodImagePickerScreen> {
  final quantityController = TextEditingController();

  String? selectedMealType;

  @override
  void dispose() {
    quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final analysisController = Get.find<FoodAnalysisController>();
    final controller = Get.find<FoodImagePickerController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Food Image Analysis')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                'Select a food image',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 25),

              // Food image preview
              Obx(() {
                final File? image = controller.selectedImage.value;

                if (image == null) {
                  return Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(Icons.fastfood, size: 80, color: Colors.grey),
                    ),
                  );
                }

                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    image,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                );
              }),

              const SizedBox(height: 25),

              // Gallery button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.pickFromGallery,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Choose from Gallery'),
                ),
              ),

              const SizedBox(height: 12),

              // Camera button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.pickFromCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Take a Photo'),
                ),
              ),

              const SizedBox(height: 12),

              // Remove image button
              TextButton(
                onPressed: controller.clearImage,
                child: const Text('Remove Image'),
              ),

              const SizedBox(height: 10),

              // Analyze button
              Obx(() {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed:
                        controller.selectedImage.value == null ||
                            analysisController.isLoading.value
                        ? null
                        : analysisController.analyzeSelectedImage,
                    icon: analysisController.isLoading.value
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.auto_awesome),
                    label: Text(
                      analysisController.isLoading.value
                          ? 'Analyzing Food...'
                          : 'Analyze Food with Gemini',
                    ),
                  ),
                );
              }),

              // Error message
              Obx(() {
                final error = analysisController.errorMessage.value;

                if (error.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(error, style: const TextStyle(color: Colors.red)),
                );
              }),

              // Editable nutrition result
              Obx(() {
                final result = analysisController.analysisResult.value;

                if (result == null) {
                  return const SizedBox.shrink();
                }

                return Card(
                  margin: const EdgeInsets.only(top: 24),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Review Nutrition Details',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Icon(Icons.auto_awesome, color: Colors.green),
                          ],
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Edit the AI-generated values if needed.',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),

                        const SizedBox(height: 20),

                        _buildInputField(
                          controller: analysisController.foodNameController,
                          label: 'Food Name',
                          keyboardType: TextInputType.text,
                        ),

                        const SizedBox(height: 16),

                        _buildInputField(
                          controller: analysisController.caloriesController,
                          label: 'Calories',
                          suffix: 'kcal',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 16),

                        _buildInputField(
                          controller: analysisController.proteinController,
                          label: 'Protein',
                          suffix: 'g',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 16),

                        _buildInputField(
                          controller: analysisController.carbsController,
                          label: 'Carbs',
                          suffix: 'g',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 16),

                        _buildInputField(
                          controller: analysisController.fatController,
                          label: 'Fat',
                          suffix: 'g',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Quantity field
                        TextField(
                          controller: quantityController,
                          decoration: InputDecoration(
                            labelText: 'Quantity',
                            hintText: 'Example: 1 whole chicken or 250 g',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Meal type dropdown
                        DropdownButtonFormField<String>(
                          initialValue: selectedMealType,
                          decoration: InputDecoration(
                            labelText: 'Meal Type',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          hint: const Text('Select meal type'),
                          items: const [
                            DropdownMenuItem(
                              value: 'Breakfast',
                              child: Text('Breakfast'),
                            ),
                            DropdownMenuItem(
                              value: 'Lunch',
                              child: Text('Lunch'),
                            ),
                            DropdownMenuItem(
                              value: 'Dinner',
                              child: Text('Dinner'),
                            ),
                            DropdownMenuItem(
                              value: 'Snacks',
                              child: Text('Snacks'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedMealType = value;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          'These values are AI estimates. '
                          'Please review and correct them before saving.',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),

                        const SizedBox(height: 20),

                        // Save Food button
                        Obx(() {
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: analysisController.isSaving.value
                                  ? null
                                  : () async {
                                      if (quantityController.text
                                          .trim()
                                          .isEmpty) {
                                        Get.snackbar(
                                          'Missing Quantity',
                                          'Please enter food quantity.',
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                        return;
                                      }

                                      if (selectedMealType == null) {
                                        Get.snackbar(
                                          'Missing Meal Type',
                                          'Please select a meal type.',
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                        return;
                                      }

                                      final success = await analysisController
                                          .saveEditedFood(
                                            quantity: quantityController.text,
                                            mealType: selectedMealType!,
                                          );
                                         // Stop if this screen is no longer active.
                                      if (!mounted) return;

                                      if(success){
                                        Get.back();

                                        // Show success message.
                                        Get.snackbar(
                                          'Success',
                                          'Food saved to your diary!',
                                          snackPosition: SnackPosition.BOTTOM,
                                          duration: const Duration(seconds: 3),
                                        );
                                      } else {
                                        Get.snackbar(
                                          'Save Failed',
                                          analysisController.errorMessage.value,
                                          snackPosition: SnackPosition.BOTTOM,
                                        );
                                      }
                                    },
                              icon: analysisController.isSaving.value
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.save),
                              label: Text(
                                analysisController.isSaving.value
                                    ? 'Saving Food...'
                                    : 'Save Food to Diary',
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required TextInputType keyboardType,
    String? suffix,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
