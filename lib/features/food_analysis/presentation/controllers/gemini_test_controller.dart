
import 'package:get/get.dart';

import '../../data/datasources/gemini_data_source.dart';

class GeminiTestController extends GetxController {
  final GeminiDataSource _dataSource;

  GeminiTestController(this._dataSource);

  final isLoading = false.obs;
  final response = ''.obs;
  final errorMessage = ''.obs;

  Future<void> testGemini() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      response.value =
      await _dataSource.generateTestResponse().timeout(Duration(seconds: 60));
    } catch (e, stackTrace) {
      errorMessage.value = e.toString();

      print('GEMINI ERROR: $e');
      print('GEMINI STACK TRACE: $stackTrace');

    } finally {
      isLoading.value = false;
    }
  }
}
