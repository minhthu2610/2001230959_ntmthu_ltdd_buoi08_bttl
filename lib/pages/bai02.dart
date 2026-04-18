import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Bai2PhotoPreviewPage extends StatefulWidget {
  const Bai2PhotoPreviewPage({super.key});

  @override
  State<Bai2PhotoPreviewPage> createState() => _Bai2PhotoPreviewPageState();
}

class _Bai2PhotoPreviewPageState extends State<Bai2PhotoPreviewPage> {
  final ImagePicker _picker = ImagePicker();
  File? _image;

  // chọn ảnh
  Future<void> pickImage(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(source: source);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  // mở fullscreen
  void openFullScreen() {
    if (_image == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FullScreenImage(imageFile: _image!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photo Preview"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //vùng hiển thị ảnh
            Expanded(
              child: Center(
                child: _image == null
                    ? const Text("Chưa có ảnh")
                    : GestureDetector(
                  onTap: openFullScreen,
                  child: Image.file(_image!),
                ),
              ),
            ),

            //buttons
            ElevatedButton(
              onPressed: () => pickImage(ImageSource.gallery),
              child: const Text("Chọn ảnh từ Gallery"),
            ),
            ElevatedButton(
              onPressed: () => pickImage(ImageSource.camera),
              child: const Text("Chụp ảnh từ Camera"),
            ),
          ],
        ),
      ),
    );
  }
}
/// FULLSCREEN PAGE

class FullScreenImage extends StatelessWidget {
  final File imageFile;

  const FullScreenImage({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.file(imageFile),
        ),
      ),
    );
  }
}