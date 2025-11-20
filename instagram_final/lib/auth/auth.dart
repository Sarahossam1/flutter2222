import 'package:flutter/material.dart';
import 'package:instagram_final/screens/login.dart';
import 'package:instagram_final/screens/signup.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  bool a=true;
  void go(){
    setState(() {
      a=!a;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(a){
      return LoginScreen(go);
    }else{
      return SignupScreen(go);
    }
  }
}
