import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Bai1MediaPickerPage extends StatefulWidget {
  const Bai1MediaPickerPage({super.key});
  @override
  State<Bai1MediaPickerPage> createState() => _Bai1MediaPickerPageState();
}
class _Bai1MediaPickerPageState extends State<Bai1MediaPickerPage> {
  final ImagePicker _picker = ImagePicker();
  File? _image;
  File? _video;

  Future<void> pickImageFromGallery() async {
    final XFile? picked =
    await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
        _video = null;
      });
    }
  }
  Future<void> pickImageFromCamera() async {
    final XFile? picked =
    await _picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
        _video = null;
      });
    }
  }
  Future<void> pickVideoFromGallery() async {
    final XFile? picked =
    await _picker.pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _video = File(picked.path);
        _image = null;
      });
    }
  }
  Future<void> pickVideoFromCamera() async {
    final XFile? picked =
    await _picker.pickVideo(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        _video = File(picked.path);
        _image = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Media Picker App"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: _image == null && _video == null
                    ? const Text("Chưa chọn ảnh hoặc video.")
                    : _image != null
                    ? Image.file(_image!)
                    : const Icon(Icons.videocam, size: 100),
              ),
            ),

            ElevatedButton(
              onPressed: pickImageFromGallery,
              child: const Text("Chọn ảnh từ Gallery"),
            ),
            ElevatedButton(
              onPressed: pickImageFromCamera,
              child: const Text("Chụp ảnh từ Camera"),
            ),
            ElevatedButton(
              onPressed: pickVideoFromGallery,
              child: const Text("Chọn video từ Gallery"),
            ),
            ElevatedButton(
              onPressed: pickVideoFromCamera,
              child: const Text("Quay video từ Camera"),
            ),
          ],
        ),
      ),
    );
  }
}