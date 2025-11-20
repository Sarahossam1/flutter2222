import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';
import 'package:instagram_final/util/exeption.dart';
import 'package:instagram_final/screens/signup.dart'; // Assuming uploadProfileToSupabase is here

class Authentication {
  FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> Login({
    required String email,
    required String password,
})async{
  try{
    await _auth.signInWithEmailAndPassword(email: email.trim(),password: password.trim());
}on FirebaseException catch (e) {
    throw exceptions(e.message.toString());
  }
  }

  Future<void> Signup({
    required String email,
    required String name,
    required String username,
    required String password,
    required File profile,
  }) async {
    String profileUrl = 'assets/download-removebg-preview.png';
    try {
      if (email.isNotEmpty &&
          password.isNotEmpty &&
          username.isNotEmpty &&
          name.isNotEmpty) {
        // Create user in Firebase Auth
        await _auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
        );

        // Upload image to Supabase if selected
        if (profile.path.isNotEmpty) {
          profileUrl = await uploadProfileToSupabase(profile);
        }

        // Store other info in Firebase Firestore
        await Firebase_Firestore().CreateUser(
          email: email,
          username: username,
          profile: profileUrl,
          name: name,
        );
      } else {
        throw exceptions('Fill in all fields');
      }
    } on FirebaseException catch (e) {
      throw exceptions(e.message.toString());
    }
  }
}

