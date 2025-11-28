import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _Music = prefs.getBool('ff_Music') ?? _Music;
    });
    _safeInit(() {
      _lessonCountForToday =
          prefs.getInt('ff_lessonCountForToday') ?? _lessonCountForToday;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  dynamic _audioRef;
  dynamic get audioRef => _audioRef;
  set audioRef(dynamic value) {
    _audioRef = value;
  }

  bool _Music = true;
  bool get Music => _Music;
  set Music(bool value) {
    _Music = value;
    prefs.setBool('ff_Music', value);
  }

  int _lessonCountForToday = 0;
  int get lessonCountForToday => _lessonCountForToday;
  set lessonCountForToday(int value) {
    _lessonCountForToday = value;
    prefs.setInt('ff_lessonCountForToday', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
