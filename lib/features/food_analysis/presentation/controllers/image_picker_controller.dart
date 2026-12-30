
import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/datasources/image_picker_data_source.dart';

class FoodImagePickerController extends GetxController {
  final ImagePickerDataSource _dataSource;

  FoodImagePickerController(this._dataSource);

  final selectedImage = Rxn<File>();

  Future<void> pickFromGallery() async {
    final XFile? image = await _dataSource.pickFromGallery();

    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  Future<void> pickFromCamera() async {
    final XFile? image = await _dataSource.pickFromCamera();

    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  void clearImage() {
    selectedImage.value = null;
  }
}
