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

Future changeAudio(String assetPath) async {
  try {
    AudioPlayer audioPlayer = FFAppState().audioRef;
    await audioPlayer.setAsset(assetPath);
    await audioPlayer.setLoopMode(LoopMode.one);
    await audioPlayer.setVolume(1);
    await audioPlayer.play();

    FFAppState().audioRef = audioPlayer;
  } catch (e) {
    print("Error changing audio: $e");
  }
}
