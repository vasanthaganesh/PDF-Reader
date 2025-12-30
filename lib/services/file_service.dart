import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class FileService {
  Future<String?> pickPdfFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        return result.files.single.path;
      } else {
        // User canceled the picker
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error picking file: $e");
      }
      return null;
    }
  }
}
