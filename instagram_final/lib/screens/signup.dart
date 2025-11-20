import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instagram_final/data/firebase_servise/firebase_auth.dart';
import 'package:instagram_final/screens/login.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/util/dialog.dart';
import 'package:instagram_final/util/exeption.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as path;

class SignupScreen extends StatefulWidget {
  final VoidCallback show;
  SignupScreen(this.show, {super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

Future<String> uploadProfileToSupabase(File file) async {
  final supabase = Supabase.instance.client;
  final fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}${path.extension(file.path)}';

  try {
    await supabase.storage.from('images').upload(fileName, file);
    final publicUrl = supabase.storage.from('images').getPublicUrl(fileName);
    return publicUrl;
  } catch (e) {
    throw Exception('Failed to upload image: $e');
  }
}

class _SignupScreenState extends State<SignupScreen> {
  final email = TextEditingController();
  FocusNode email_F = FocusNode();
  final password = TextEditingController();
  FocusNode password_F = FocusNode();
  final name = TextEditingController();
  FocusNode name_F = FocusNode();
  final username = TextEditingController();
  FocusNode username_F = FocusNode();

  File? _profileImage;

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(width: 96.w, height: 60.h),
            Center(
              child: Image.asset(
                'assets/Instagram_logo.png',
                width: 220.w,
                height: 110.h,
              ),
            ),
            SizedBox(height: 10.h),
            Center(
              child: GestureDetector(
                onTap: pickImage,
                child: CircleAvatar(
                  radius: 36.r,
                  backgroundColor: Colors.grey,
                  backgroundImage: _profileImage != null
                      ? FileImage(_profileImage!)
                      : AssetImage('assets/download-removebg-preview.png') as ImageProvider,
                ),
              ),
            ),
            SizedBox(height: 40.h),
            Textfield(email, 'Email', email_F),
            SizedBox(height: 20.h),
            Textfield(name, 'Name', name_F),
            SizedBox(height: 20.h),
            Textfield(username, 'Username', username_F),
            SizedBox(height: 20.h),
            Textfield(password, 'Password', password_F),
            SizedBox(height: 20.h),
            Signup(),
            SizedBox(height: 100.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Divider(
                color: Colors.grey,
                thickness: 1,
              ),
            ),
            SizedBox(height: 5.h),
            Have(),
          ],
        ),
      ),
    );
  }

  Widget Have() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account?",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          GestureDetector(
            onTap: widget.show,
            child: Text(
              " Log In",
              style: TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget Signup() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: InkWell(
        onTap: () async {
          try {
            await Authentication().Signup(
              email: email.text,
              name: name.text,
              username: username.text,
              password: password.text,
              profile: _profileImage ?? File(''),
            );
          } on exceptions catch (e) {
            dialogeBuilder(context, e.message);
          }
        },
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 44.h,
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text(
            'Sign Up',
            style: TextStyle(fontSize: 23, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget Textfield(TextEditingController controller, String type, FocusNode focusNode) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.2),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: TextField(
          style: TextStyle(fontSize: 18),
          controller: controller,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: type,
            hintStyle: TextStyle(color: Colors.grey.withOpacity(0.6)),
            contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.2), width: 2.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.2), width: 2.w),
            ),
          ),
        ),
      ),
    );
  }
}
