import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBNxgES6XYczB3g8vftvCnqV6L-DsOKJaI",
            authDomain: "beatmotionproyectog3.firebaseapp.com",
            projectId: "beatmotionproyectog3",
            storageBucket: "beatmotionproyectog3.firebasestorage.app",
            messagingSenderId: "436675725663",
            appId: "1:436675725663:web:92deb221857e1ca8fb8eea",
            measurementId: "G-KE4DM195V5"));
  } else {
    await Firebase.initializeApp();
  }
}
