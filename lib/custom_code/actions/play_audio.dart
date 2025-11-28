// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:just_audio/just_audio.dart';

Future<void> playAudio() async {
  try {
    AudioPlayer audioPlayer = FFAppState().audioRef;
    if (audioPlayer != null) {
      await audioPlayer.setLoopMode(
          LoopMode.one); // Set the player to loop the current track
      await audioPlayer.setVolume(1);
      await audioPlayer.play(); // Play the audio
    }
  } catch (e) {
    print("Error initializing or playing audio from asset: $e");
  }
}
