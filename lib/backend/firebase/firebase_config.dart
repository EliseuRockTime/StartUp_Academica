import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD7EdKxkV_UzsO_E1CDOzziVQpFxE_TBes",
            authDomain: "startup-academica-29363.firebaseapp.com",
            projectId: "startup-academica-29363",
            storageBucket: "startup-academica-29363.firebasestorage.app",
            messagingSenderId: "815725232801",
            appId: "1:815725232801:web:bc6057ad7f61e8994e66e0",
            measurementId: "G-1BPTP6555X"));
  } else {
    await Firebase.initializeApp();
  }
}
