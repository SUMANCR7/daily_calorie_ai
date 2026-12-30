
import 'package:image_picker/image_picker.dart';

class ImagePickerDataSource {
  final ImagePicker _picker = ImagePicker();

  // Pick image from Gallery
  Future<XFile?> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1024,
      maxHeight: 1024,
    );

    return image;
  }

  // Capture image using Camera
  Future<XFile?> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      maxWidth: 1024,
      maxHeight: 1024,
    );

    return image;
  }
}
