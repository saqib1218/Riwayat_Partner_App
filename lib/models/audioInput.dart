class Audioinput {
  bool isRecording = false;
  bool isPlaying = false;
  String? audioPath;

  void reset() {
    isPlaying = false;
    isRecording = false;
    audioPath = null;
  }
}