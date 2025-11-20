import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:instagram_final/auth/mainpage.dart';
import 'package:instagram_final/screens/login.dart';
import 'package:instagram_final/auth/auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/firebase_options.dart';
import 'package:instagram_final/screens/signup.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Add this line

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Supabase.initialize(
    url: 'https://hzxwojvrhavcpvlfehvd.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6eHdvanZyaGF2Y3B2bGZlaHZkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDA3NTY5MzEsImV4cCI6MjA1NjMzMjkzMX0.ScMakR4eRIB9jkWbDjzf1aVX3vve04uDrU78bccW6TA',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: const MainPage(),
    );
  }
}