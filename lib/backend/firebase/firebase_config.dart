import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBzrE1FBl03oxSEtHcVeqamsokprZ5eI6w",
            authDomain: "heartbreak-hollow.firebaseapp.com",
            projectId: "heartbreak-hollow",
            storageBucket: "heartbreak-hollow.firebasestorage.app",
            messagingSenderId: "278088707462",
            appId: "1:278088707462:web:fa676a45e0b12cf9f6d007",
            measurementId: "G-0X0KKRC4NC"));
  } else {
    await Firebase.initializeApp();
  }
}
