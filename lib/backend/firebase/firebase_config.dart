import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyChWWvKMcYjUd8WzxJjAFPDlNJ6zJu5mbo",
            authDomain: "beeworkflutterflow-cce83i.firebaseapp.com",
            projectId: "beeworkflutterflow-cce83i",
            storageBucket: "beeworkflutterflow-cce83i.firebasestorage.app",
            messagingSenderId: "704176026784",
            appId: "1:704176026784:web:ca963af748099ab89705c5"));
  } else {
    await Firebase.initializeApp();
  }
}
