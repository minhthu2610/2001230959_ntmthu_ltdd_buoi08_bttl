import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Bai4AudioPage extends StatefulWidget {
  const Bai4AudioPage({super.key});
  @override
  State<Bai4AudioPage> createState() => _Bai4AudioPageState();
}
class _Bai4AudioPageState extends State<Bai4AudioPage> {
  final AudioPlayer _player = AudioPlayer();
  // playlist
  final List<String> playlist = [
    'audios/alittledreamofme.mp3',
    'audios/depma.mp3',
    'audios/nguoiimlanggapnguoihaynoi.mp3',
  ];
  int currentIndex = 0;
  bool isPlaying = false;
  // ▶ play
  Future<void> playAudio() async {
    await _player.play(AssetSource(playlist[currentIndex]));
    setState(() {
      isPlaying = true;
    });
  }
  // ⏸ pause
  Future<void> pauseAudio() async {
    await _player.pause();
    setState(() {
      isPlaying = false;
    });
  }
  // ⏹ stop
  Future<void> stopAudio() async {
    await _player.stop();
    setState(() {
      isPlaying = false;
    });
  }
  // ⏭ next
  Future<void> nextAudio() async {
    currentIndex = (currentIndex + 1) % playlist.length;
    await playAudio();
  }
  // ⏮ previous
  Future<void> previousAudio() async {
    currentIndex =
        (currentIndex - 1 + playlist.length) % playlist.length;
    await playAudio();
  }
  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    String currentSong =
        playlist[currentIndex].split('/').last;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Audio Player"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.music_note, size: 100),
          const SizedBox(height: 20),
          Text(
            "🎵 $currentSong",
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 30),
          //controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: previousAudio,
                icon: const Icon(Icons.skip_previous, size: 40),
              ),
              IconButton(
                onPressed: isPlaying ? pauseAudio : playAudio,
                icon: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 40,
                ),
              ),
              IconButton(
                onPressed: stopAudio,
                icon: const Icon(Icons.stop, size: 40),
              ),
              IconButton(
                onPressed: nextAudio,
                icon: const Icon(Icons.skip_next, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}