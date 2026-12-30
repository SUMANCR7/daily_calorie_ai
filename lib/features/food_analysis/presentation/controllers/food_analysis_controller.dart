
import 'package:get/get.dart';

import '../../data/datasources/gemini_data_source.dart';
import 'image_picker_controller.dart';

class FoodAnalysisController extends GetxController {
  final GeminiDataSource _dataSource;
  final FoodImagePickerController _imagePickerController;

  FoodAnalysisController(
      this._dataSource,
      this._imagePickerController,
      );

  final isLoading = false.obs;
  final analysisResult = ''.obs;
  final errorMessage = ''.obs;

  Future<void> analyzeSelectedImage() async {
    final image = _imagePickerController.selectedImage.value;

    if (image == null) {
      errorMessage.value = 'Please select a food image first.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    analysisResult.value = '';

    try {
      analysisResult.value = await _dataSource
          .analyzeFoodImage(image)
          .timeout(const Duration(seconds: 150));
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
