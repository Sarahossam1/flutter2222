import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class PostScreen extends StatefulWidget{
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreen();
}

class _PostScreen extends State<PostScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold(body: Center(
      child: Text('Post Screen'),),
    );
  }
}