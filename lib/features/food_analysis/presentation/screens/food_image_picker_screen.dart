import 'dart:io';

import 'package:daily_calorie_ai/features/food_analysis/presentation/controllers/food_analysis_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/image_picker_controller.dart';

class FoodImagePickerScreen extends StatelessWidget {
  const FoodImagePickerScreen({super.key});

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

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.pickFromGallery,
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Choose from Gallery'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.pickFromCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Take a Photo'),
                ),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: controller.clearImage,
                child: const Text('Remove Image'),
              ),

              const SizedBox(height: 10),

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

              Obx(() {
                if (analysisController.errorMessage.value.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    analysisController.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }),

              Obx(() {
                if (analysisController.analysisResult.value.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text(
                    analysisController.analysisResult.value,
                    style: const TextStyle(fontSize: 16),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
