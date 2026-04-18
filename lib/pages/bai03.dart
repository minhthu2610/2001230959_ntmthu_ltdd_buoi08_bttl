import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class Bai3VideoPage extends StatefulWidget {
  const Bai3VideoPage({super.key});

  @override
  State<Bai3VideoPage> createState() => _Bai3VideoPageState();
}
class _Bai3VideoPageState extends State<Bai3VideoPage> {
  final ImagePicker _picker = ImagePicker();
  File? _videoFile;
  VideoPlayerController? _controller;
  // chọn/quay video
  Future<void> pickVideo(ImageSource source) async {
    final XFile? picked = await _picker.pickVideo(source: source);
    if (picked != null) {
      _videoFile = File(picked.path);
      //dispose controller cũ
      _controller?.dispose();
      _controller = VideoPlayerController.file(_videoFile!)
        ..initialize().then((_) {
          setState(() {});
        });
    }
  }
  // play / pause
  void togglePlay() {
    if (_controller == null) return;
    setState(() {
      _controller!.value.isPlaying
          ? _controller!.pause()
          : _controller!.play();
    });
  }
  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Video Player"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // video view
            Expanded(
              child: Center(
                child: _controller == null ||
                    !_controller!.value.isInitialized
                    ? const Text("Chưa có video")
                    : AspectRatio(
                  aspectRatio:
                  _controller!.value.aspectRatio,
                  child: VideoPlayer(_controller!),
                ),
              ),
            ),
            // play/pause
            ElevatedButton(
              onPressed: togglePlay,
              child: const Text("Play / Pause"),
            ),
            const SizedBox(height: 10),
            // buttons
            ElevatedButton(
              onPressed: () => pickVideo(ImageSource.gallery),
              child: const Text("Chọn video từ Gallery"),
            ),
            ElevatedButton(
              onPressed: () => pickVideo(ImageSource.camera),
              child: const Text("Quay video từ Camera"),
            ),
          ],
        ),
      ),
    );
  }
}