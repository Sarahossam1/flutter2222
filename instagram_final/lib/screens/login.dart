import 'package:flutter/material.dart';
import 'package:instagram_final/data/firebase_servise/firebase_auth.dart';
import 'package:instagram_final/screens/login.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback show;
  const LoginScreen(this.show, {super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  FocusNode email_F = FocusNode();
  final password = TextEditingController();
  FocusNode password_F = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(width: 96.w, height: 170.h),
            Center(
              child: Image.asset('assets/Instagram_logo.png',
                width: 220.w,
                height: 110.h,
              ),
            ),
            SizedBox(height: 0.h),
            Textfield(email, 'Email', email_F),
            SizedBox(height: 15.h,),
            Textfield(password, 'Password', password_F),
            SizedBox(height: 10.h),
            Forgot(),
            SizedBox(height: 15.h),
            Login(),
            SizedBox(height: 20.h,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Divider(
                color: Colors.grey,
                thickness: 1,
              ),
            ),
            SizedBox(height: 2.h,),
            Have()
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
            "Dont have an account?",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
          GestureDetector(
            onTap: widget.show,
            child:
            Text(
              " Sign Up",
              style: TextStyle(
                fontSize: 20,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget Login() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: InkWell(
         onTap: (){
           Authentication().Login(email: email.text,password: password.text);
         },
          child: Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 44.h,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(7.r),
            ),

            child: Text(
              'Log In',
              style: TextStyle(
                fontSize: 23,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ),
    );
  }

  Widget Forgot() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Text(
        'Forgot Password?',
        style: TextStyle(
          fontSize: 18,
          color: Colors.blue,
          fontWeight: FontWeight.bold,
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
            contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1.w),
            ),
          ),
        ),
      ),
    );
  }

}


