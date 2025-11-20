import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class StorageProvider extends ChangeNotifier {
  File? imageFile;
  final ImagePicker picker = ImagePicker();

  /// Picks an image from the gallery and updates the state
  Future<void> pickImage() async {
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        imageFile = File(image.path);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      throw Exception('Failed to pick image: $e');
    }
  }

  /// Uploads the file to Supabase and returns the public URL
  Future<String> uploadImage(File file, {required String folder}) async {
    try {
      // Get file extension
      final extension = file.path.split('.').last;
      final fileName = '${folder}_${DateTime.now().millisecondsSinceEpoch}.$extension';
      final path = '$folder/$fileName';

      // Upload the file
      await Supabase.instance.client.storage
          .from('images')
          .upload(path, file);

      // Retrieve public URL
      final String publicUrl =
          Supabase.instance.client.storage.from('images').getPublicUrl(path);

      return publicUrl;
    } catch (e) {
      debugPrint('Error uploading file: $e');
      throw Exception('Failed to upload file: $e');
    }
  }

  /// Clears the selected image
  void clearImage() {
    imageFile = null;
    notifyListeners();
  }
}