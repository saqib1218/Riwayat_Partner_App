import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:path/path.dart' as p;

class MediaHelper {
  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  File? pickedDocument;

  Future<void> startRecording({String fileName = 'recording.m4a'}) async {
    if (!await _audioRecorder.hasPermission()) return;
    final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    final String filePath = p.join(appDocumentsDir.path, fileName);
    await _audioRecorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: filePath,
    );
  }

  Future<String?> stopRecording() async {
    try {
      return await _audioRecorder.stop();
    } catch (e) {
      print("error in audio file: $e");
    }
    return null;
  }

  Future<void> playAudio(String path) async {
    if (!File(path).existsSync()) return;

    await _audioPlayer.setFilePath(path!);
    await _audioPlayer.play();

  }

  Future<void> stopPlaying() async {
    await _audioPlayer.stop();
  }

  void disposeResources() {
    _audioPlayer.dispose();
  }

  Future<File?> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (result != null && result.files.single.path != null) {
        pickedDocument = File(result.files.single.path!);
        return pickedDocument!;
      }
    } catch (e) {
      print("Error picking document: $e");
    }
    return null;
  }
}
