
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

class CloudinaryDataSource {
  final Dio _dio = Dio();

  Future<String> uploadProfilePhoto({
    required File imageFile,
  }) async {
    const cloudName = 'jymb3gl4';
    const uploadPreset = 'dailycal_profile';

    final url =
        'https://api.cloudinary.com/v1_1/$cloudName/image/upload';

    final formData = FormData.fromMap({
      'upload_preset': uploadPreset,
      'file': await MultipartFile.fromFile(
        imageFile.path,
      ),
    });

    final response = await _dio.post(
      url,
      data: formData,
    );

    return response.data['secure_url'] as String;
  }
}
